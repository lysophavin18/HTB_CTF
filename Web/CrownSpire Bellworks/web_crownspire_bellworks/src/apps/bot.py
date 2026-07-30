#!/usr/bin/env python3
import os
import re
import time
import http.client

import requests

REGISTRY_PORT = int(os.environ.get("REGISTRY_PORT", "7000"))
EDGE_PORT = int(os.environ.get("EDGE_PORT", os.environ.get("PORT", "8080")))
ADMIN_USER = os.environ.get("ADMIN_USER", "warden")
ADMIN_PASSWORD = os.environ.get("ADMIN_PASSWORD", "")
POLL_SECONDS = float(os.environ.get("BOT_POLL_SECONDS", "5"))

REGISTRY = "http://127.0.0.1:%d" % REGISTRY_PORT


def log(msg):
    print("[review] %s" % msg, flush=True)


def login():
    try:
        r = requests.post(REGISTRY + "/admin/login",
                          data={"username": ADMIN_USER, "password": ADMIN_PASSWORD},
                          allow_redirects=False, timeout=8)
    except Exception as exc:
        log("login error: %r" % exc)
        return None
    m = re.search(r"(registry_session=[^;]+)", r.headers.get("set-cookie", ""))
    return m.group(1) if m else None


def is_same_origin_path(ref):
    if not isinstance(ref, str) or not ref or len(ref) > 400:
        return False
    if not ref.startswith("/") or ref.startswith("//"):
        return False
    if "\\" in ref or "://" in ref:
        return False
    if any(ord(c) <= 0x20 for c in ref):
        return False
    return True


def review(ref, cookie):
    conn = http.client.HTTPConnection("127.0.0.1", EDGE_PORT, timeout=8)
    try:
        conn.putrequest("GET", ref, skip_accept_encoding=True)
        conn.putheader("Cookie", cookie)
        conn.putheader("User-Agent", "bellworks-proctor/1.0")
        conn.endheaders()
        resp = conn.getresponse()
        resp.read()
        return resp.status
    finally:
        conn.close()


def mark_done(item_id, cookie):
    try:
        requests.post(REGISTRY + "/internal/queue/done",
                      headers={"Cookie": cookie}, json={"id": item_id}, timeout=8)
    except Exception as exc:
        log("update error #%s: %r" % (item_id, exc))


def main():
    if not ADMIN_PASSWORD:
        log("operator credentials not configured; idling.")
    cookie = None
    while True:
        try:
            if cookie is None:
                cookie = login()
                if cookie is None:
                    time.sleep(POLL_SECONDS)
                    continue
                log("signed in to the operator console")

            r = requests.get(REGISTRY + "/internal/queue",
                             headers={"Cookie": cookie}, timeout=8)
            if r.status_code == 403:
                cookie = None
                time.sleep(POLL_SECONDS)
                continue

            for it in (r.json() or {}).get("items", []):
                ref = it.get("reference")
                iid = it.get("id")
                if is_same_origin_path(ref):
                    try:
                        status = review(ref, cookie)
                        log("reviewed #%s %s -> %s" % (iid, ref, status))
                    except Exception as exc:
                        log("fetch error #%s: %r" % (iid, exc))
                else:
                    log("skipped #%s (not a same-origin reference)" % iid)
                mark_done(iid, cookie)
        except Exception as exc:
            log("cycle error: %r" % exc)
        time.sleep(POLL_SECONDS)


if __name__ == "__main__":
    main()
