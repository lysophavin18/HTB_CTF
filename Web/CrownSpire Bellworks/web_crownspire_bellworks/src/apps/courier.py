import os
import json
import time
import hmac
import base64
import socket
import hashlib
import ipaddress
import threading
from urllib.parse import urlsplit, unquote

import requests
from flask import Flask, request, Response

SESSION_SECRET = os.environ.get("SESSION_SECRET", "")
COURIER_PORT = int(os.environ.get("COURIER_PORT", "7002"))

_dispatch_lock = threading.Lock()

ALLOWED_SCHEMES = {"http", "https"}
WITHHELD_HEADERS = {"authorization", "cookie", "host", "content-length",
                    "connection", "transfer-encoding", "te"}

app = Flask(__name__)


def _b64url_decode(segment):
    return base64.urlsafe_b64decode(segment + "=" * (-len(segment) % 4))


def verify_registry_session(raw_cookie):
    if not raw_cookie or "." not in raw_cookie:
        return None
    parts = unquote(raw_cookie).split(".")
    if len(parts) != 2:
        return None
    encoded, signature = parts
    expected = base64.urlsafe_b64encode(
        hmac.new(SESSION_SECRET.encode(), encoded.encode(), hashlib.sha256).digest()
    ).rstrip(b"=").decode()
    if not hmac.compare_digest(signature, expected):
        return None
    try:
        payload = json.loads(_b64url_decode(encoded))
    except Exception:
        return None
    exp = payload.get("exp")
    if not isinstance(exp, (int, float)) or exp < time.time() * 1000:
        return None
    return payload


def require_high_scribe():
    payload = verify_registry_session(request.cookies.get("registry_session"))
    if not payload or payload.get("role") != "admin":
        return None
    return payload


def validate_address(raw_address):
    parsed = urlsplit(raw_address)
    if parsed.scheme.lower() not in ALLOWED_SCHEMES:
        raise ValueError("The runner carries only http and https dispatches.")
    host = parsed.hostname
    if not host:
        raise ValueError("The runner needs a bell-post address to ride to.")
    port = parsed.port or (443 if parsed.scheme.lower() == "https" else 80)
    try:
        infos = socket.getaddrinfo(host, port, proto=socket.IPPROTO_TCP)
    except socket.gaierror:
        raise ValueError("No bell-post answers at that address.")
    for info in infos:
        ip = ipaddress.ip_address(info[4][0])
        if (ip.is_loopback or ip.is_private or ip.is_link_local
                or ip.is_reserved or ip.is_multicast or ip.is_unspecified):
            raise ValueError("The runner will not ride into Crownspire's sealed wards.")
    return host, infos[0][4][0]


def _withheld(raw_name):
    name = str(raw_name)
    colon = name.find(":")
    if colon != -1:
        name = name[:colon]
    prefix = name
    for i, ch in enumerate(name):
        if ch <= " ":
            prefix = name[:i]
            break
    stripped = "".join(ch for ch in name if ch > " ")
    return prefix.lower() in WITHHELD_HEADERS or stripped.lower() in WITHHELD_HEADERS


def _json(payload, status):
    return Response(json.dumps(payload), status=status, mimetype="application/json")


EMBLEM = "/static/art/emblem.png"


def _nav(authed):
    if authed:
        links = (
            '<a href="/registry">Bellworks</a>'
            '<a href="/notices">Notices</a>'
            '<a href="/admin">Keeper</a>'
            '<a href="/admin/courier" class="active">Service Runner</a>'
            '<span class="standing">Keeper</span>'
            '<a href="/logout" class="logout">Withdraw</a>'
        )
    else:
        links = (
            '<a href="/registry">Bellworks</a>'
            '<a href="/notices">Notices</a>'
            '<a href="/login">Present mark</a>'
            '<a href="/signup" class="cta">Record</a>'
        )
    return (
        '<nav class="topnav"><div class="bar-in">'
        f'<a class="brand" href="/"><img src="{EMBLEM}" alt="">'
        '<span class="wm">Crownspire Bellworks<small>Bell-Signal Control</small></span></a>'
        '<span class="nav-spacer"></span>'
        f'<div class="navlinks">{links}</div></div></nav>'
    )


def _realmbar():
    return (
        '<div class="realmbar"><div class="bar-in">'
        '<span class="rb"><b>Standing cadence XVII</b></span><span class="rb-sep">&middot;</span>'
        '<span class="rb">dusk curfew in the lower wards</span><span class="rb-sep">&middot;</span>'
        '<span class="rb">emergency ring reserved to the Keeper</span><span class="rb-sep">&middot;</span>'
        '<span class="rb accent">movement by verified mark</span></div></div>'
    )


def _casement(name, body, meta=""):
    folio = f'<span class="folio">{meta}</span>' if meta else ''
    return (
        f'<section class="leaf"><header class="leaf-hd"><span class="ttl">{name}</span>{folio}</header>'
        f'<div class="leaf-bd">{body}</div></section>'
    )


def _page(title, inner, narrow=True, authed=True):
    main_class = "gate narrow" if narrow else "gate"
    return (
        '<!doctype html><html lang="en"><head><meta charset="utf-8">'
        '<meta name="viewport" content="width=device-width, initial-scale=1">'
        f'<title>{title} &middot; Crownspire Bellworks</title>'
        f'<link rel="icon" href="{EMBLEM}">'
        '<link rel="stylesheet" href="/assets/bellworks.css"></head>'
        '<body class="brand-bellworks"><canvas id="embers"></canvas>'
        f'<header class="topbar">{_nav(authed)}{_realmbar()}</header>'
        '<div class="shell">'
        f'<main class="{main_class}">{inner}</main>'
        '<footer>Crownspire Bellworks &middot; Bell-Signal Control &middot; By bell and witness</footer>'
        '</div>'
        '<script src="/assets/bellworks.js" defer></script></body></html>'
    )


COURIER_JS = """
(function(){
  var rows=document.getElementById('hdr-rows');
  function addRow(k,v){
    var div=document.createElement('div');div.className='kv-row';
    var n=document.createElement('input');n.placeholder='Header';n.className='h-name';n.value=k||'';
    var val=document.createElement('input');val.placeholder='Value';val.className='h-val';val.value=v||'';
    var del=document.createElement('button');del.type='button';del.className='kv-del';del.setAttribute('aria-label','remove header');
    del.addEventListener('click',function(){div.remove();});
    div.appendChild(n);div.appendChild(val);div.appendChild(del);rows.appendChild(div);
  }
  document.getElementById('add-hdr').addEventListener('click',function(){addRow();});
  addRow();addRow();
  var rb=document.getElementById('reply-body'),rs=document.getElementById('reply-status');
  var btn=document.getElementById('dispatch');
  btn.addEventListener('click',function(){
    var address=document.getElementById('address').value;
    var body=document.getElementById('parcel').value;
    var headers={};
    document.querySelectorAll('#hdr-rows .kv-row').forEach(function(r){
      var k=r.querySelector('.h-name').value.trim();
      if(k)headers[k]=r.querySelector('.h-val').value;
    });
    var payload={address:address,headers:headers};
    if(body)payload.body=body;
    rs.textContent='dispatching\\u2026';
    rb.classList.remove('empty');rb.textContent='';
    btn.disabled=true;
    fetch('/admin/courier',{method:'POST',headers:{'Content-Type':'application/json'},body:JSON.stringify(payload)})
    .then(function(r){var ct=r.headers.get('content-type')||'';return r.text().then(function(t){return{status:r.status,ct:ct,text:t};});})
    .then(function(res){
      rs.innerHTML='reply <b>'+res.status+'</b> \\u00b7 '+res.ct.replace(/[<>&]/g,'');
      rb.textContent=res.text.length?res.text:'(empty reply)';
    })
    .catch(function(e){rs.textContent='no reply';rb.textContent=String(e);})
    .finally(function(){btn.disabled=false;});
  });
})();
"""


def render_console():
    body = (
        '<p class="lede illuminated">Run a dispatch to an outside bell-post. The runner carries the headers and '
        'parcel you set down, and returns the bell-post&#39;s reply. Runners ride only beyond the walls; '
        'Crownspire&#39;s own wards are barred to them.</p>'
        '<label for="address">Bell-post address</label>'
        '<input id="address" placeholder="https://post.example/record">'
        '<label>Dispatch headers</label>'
        '<div id="hdr-rows" class="kv"></div>'
        '<button type="button" id="add-hdr" class="kv-add">+ add header</button>'
        '<label for="parcel">Parcel</label>'
        '<textarea id="parcel" placeholder=\'{"note":"scheduled dispatch"}\'></textarea>'
        '<div class="actions"><button class="btn" type="button" id="dispatch"><p>Run dispatch</p></button>'
        '<span class="spacer"></span><span class="dim" style="font-size:13px">a POST is sent &middot; reply up to 64 KiB</span></div>'
        '<div class="reply-head"><span class="rh-title">The Reply</span><span class="spacer"></span>'
        '<span id="reply-status" class="status-dot"></span></div>'
        '<div id="reply-body" class="reply-body empty">No dispatch has been run.</div>'
    )
    inner = _casement('Service Runner', body, meta='keeper egress') + f'<script>{COURIER_JS}</script>'
    return _page("Service Runner", inner, narrow=False)


@app.route("/admin/courier", methods=["GET", "POST"])
def courier():
    if not require_high_scribe():
        if request.method == "GET":
            return Response(_page("Sealed", _casement("Sealed Office",
                '<p class="flash err">Only the Keeper may run dispatches.</p>'
                '<div class="actions"><a class="btn" href="/admin/login"><p>Keeper sign-in</p></a></div>',
                meta="no admittance"), authed=False),
                status=403, mimetype="text/html")
        return _json({"error": "forbidden",
                      "message": "Only the Keeper may run dispatches."}, 403)

    dispatch = request.get_json(silent=True, force=True) or {}
    address = dispatch.get("address") or ""
    if not address:
        if request.method == "GET":
            return Response(render_console(), mimetype="text/html")
        return _json({"error": "bad_request",
                      "message": "Name an 'address' for the runner to ride to."}, 400)

    parcel_headers = dispatch.get("headers") or {}
    if not isinstance(parcel_headers, dict):
        return _json({"error": "bad_request", "message": "'headers' must be an object."}, 400)
    carried = {str(k): str(v) for k, v in parcel_headers.items()
               if not _withheld(k)}

    parcel = dispatch.get("body")
    parcel_bytes = parcel.encode("utf-8") if isinstance(parcel, str) else b""

    with _dispatch_lock:
        try:
            vhost, vip = validate_address(address)
        except ValueError as exc:
            return _json({"error": "sealed", "message": str(exc)}, 400)

        real_getaddrinfo = socket.getaddrinfo

        def pinned_getaddrinfo(host, *args, **kwargs):
            return real_getaddrinfo(vip if host == vhost else host, *args, **kwargs)

        socket.getaddrinfo = pinned_getaddrinfo
        try:
            record = requests.request(
                "POST",
                address,
                headers=carried,
                data=parcel_bytes,
                allow_redirects=False,
                timeout=8,
            )
        except requests.RequestException as exc:
            return _json({"error": "no_reply", "message": str(exc)}, 502)
        finally:
            socket.getaddrinfo = real_getaddrinfo

    return Response(
        record.content[:65536],
        status=record.status_code,
        content_type=record.headers.get("Content-Type", "application/octet-stream"),
    )


if __name__ == "__main__":
    if not SESSION_SECRET:
        raise SystemExit("SESSION_SECRET must be set so the courier console can verify Registry sessions.")
    app.run(host="127.0.0.1", port=COURIER_PORT, threaded=True)
