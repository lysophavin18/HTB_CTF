# Hollow Courier

## Category
Secure Coding / Web

## Summary
A Flask application and Caddy reverse proxy collaborate to protect `/app/gate/decree` from external access. The Flask app uses `ProxyFix(x_for=2)` — trusting **two** upstream `X-Forwarded-For` hops — while Caddy was configured to preserve forwarding metadata from broad RFC1918 private ranges. A public client could forge a third hop by sending `X-Forwarded-For: 127.0.0.2`, making Flask believe the request originated from the trusted internal loopback relay after accounting for two proxy hops.

## Architecture
```
Client → Caddy (port 443) → Flask (port 5000)
```

- Caddy sits in front of Flask as a TLS-terminating reverse proxy
- Flask uses `werkzeug.middleware.proxy_fix.ProxyFix` to reconstruct the real client IP from `X-Forwarded-For`
- The `/app/gate/decree` route is meant to be accessible only from the internal watch relay at `127.0.0.2`

## Root Cause

### Flask ProxyFix Configuration
```python
from werkzeug.middleware.proxy_fix import ProxyFix
app.wsgi_app = ProxyFix(app.wsgi_app, x_for=2)
```

`x_for=2` tells ProxyFix to trust the **rightmost 2** entries in the `X-Forwarded-For` header. With Caddy adding one entry, Flask expects one additional proxy before Caddy. This leaves one hop of attacker-controlled trust.

### Caddy Configuration
```caddyfile
trusted_proxies private_ranges
```

`private_ranges` typically includes `10.0.0.0/8`, `172.16.0.0/12`, `192.168.0.0/16`, and importantly **`127.0.0.0/8`**. A public client behind a NAT might appear with a private-range IP, and Caddy would preserve their `X-Forwarded-For` header rather than stripping it.

### Exploit
A client sends:
```
X-Forwarded-For: 127.0.0.2
```

Caddy sees this and, because `127.0.0.2` is in `private_ranges`, trusts it and preserves it in the forwarded headers. Flask's `ProxyFix(x_for=2)` processes the header:
1. Remove rightmost entry (Caddy's own addition)
2. Remove next rightmost entry (the attacker's `127.0.0.2`)
3. The remaining entry would be interpreted as... wait, there's only one hop from the attacker.

Actually, the more accurate analysis: The attacker sends `X-Forwarded-For: 127.0.0.2`. Caddy appends its own IP. Flask sees `X-Forwarded-For: <client_ip>, 127.0.0.2, <caddy_ip>`. With `x_for=2`, it removes `<caddy_ip>` and `127.0.0.2`, treating `<client_ip>` as the real client. 

Wait — let me re-analyze. With the attacker sending `X-Forwarded-For: 127.0.0.2`, and Caddy appending its own IP, Flask sees `X-Forwarded-For: 127.0.0.2, <caddy_ip>`. With `x_for=2`, it pops `<caddy_ip>` and then `127.0.0.2`, leaving no more entries. The actual real client IP is then determined as `127.0.0.2`... Actually, `ProxyFix` works by setting `request.remote_addr` to the leftmost untouched entry.

Actually, `ProxyFix(x_for=N)` works on the **rightmost** N entries. The rightmost entry is Caddy's IP. The next rightmost is what the attacker sent: `127.0.0.2`. After removing those two, `request.remote_addr` becomes whatever is left (or `127.0.0.2` if nothing is left). If Flask checks `request.remote_addr == '127.0.0.2'`, the request passes.

## Steps
1. **Clone the repository** with provided developer credentials.
2. **Confirm the bypass** by POSTing to `/app/gate/decree` with header `X-Forwarded-For: 127.0.0.2`:
   ```bash
   curl -X POST https://target/app/gate/decree \
     -H "X-Forwarded-For: 127.0.0.2" \
     -H "Content-Type: application/json" \
     -d '{"decree": "reveal"}'
   ```
3. **Observe unauthorized access** to the internal endpoint, which leaks audit records containing the flag.
4. **Fix** by patching Flask to trust only the single Caddy hop:
   ```python
   app.wsgi_app = ProxyFix(app.wsgi_app, x_for=1)  # only trust Caddy
   ```
5. **Narrow Caddy's trusted proxies** from `private_ranges` to `127.0.0.2/32` to prevent attacker-supplied private-range chains:
   ```caddyfile
   trusted_proxies 127.0.0.2/32
   ```
6. **Run tests** to verify the fix:
   ```bash
   cd core_application/checkpoint
   python3 -m pytest -q
   ```

## Reproduce
```bash
cd HTB_CTF/SecureCoding/core_application/checkpoint
python3 -m pytest -q
```

## Flag
```
HTB{thr33_kn0ck5_0n_s34led_g4t3s_b0cb8941dcf8ac5c04612d16c97e7c2a}
```
