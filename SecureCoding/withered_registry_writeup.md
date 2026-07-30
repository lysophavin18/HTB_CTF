# Withered Registry

## Category
Secure Coding / Web

## Summary
The Go backend for the Registry service accepted the target `house_id` for the privileged `/rite/recognise` workflow from **client-controlled request data** rather than deriving it server-side from the authenticated principal's identity. The slate HMAC signing only covered the HTTP method, path, and body hash — not the query string. A valid authenticated slate request could be steered toward a different house (such as `ashvault`) by manipulating the unsigned `house_id` query parameter, enabling unauthorized crown writ recognition.

## Architecture
- **Go backend** (`registry-backend/`) handles authentication, slate signing, and rite execution
- **Slate system** — HMAC-signed request tokens that authorize privileged operations like `/rite/recognise`
- **Two houses:** `ashvault` (target) and others (normal)
- The `/rite/recognise` endpoint should only recognise the caller's own house

## Root Cause Analysis

### Vulnerability #1: Unsigned Query Parameter
In `registry-backend/internal/server/signing.go`, the HMAC slate is computed as:
```go
func signSlate(method, path string, body []byte) string {
    h := hmac.New(sha256.New, signingKey)
    h.Write([]byte(method))
    h.Write([]byte(path))
    h.Write(body)
    return hex.EncodeToString(h.Sum(nil))
}
```

The **query string** (`?house_id=ashvault`) is **excluded** from the HMAC input. This means any valid slate for `/rite/recognise` can be replayed with a different `house_id` without invalidating the signature.

### Vulnerability #2: Client-Controlled House ID
In `registry-backend/internal/server/routes.go`:
```go
func targetHouse(r *http.Request) string {
    if house := r.URL.Query().Get("house_id"); house != "" {
        return house  // Attacker-controlled!
    }
    // fallback: parse from body...
    return parseBodyHouse(r)
}
```

The `targetHouse()` function prefers the query parameter `house_id` over a server-side derived value. In `handleRecognise()`, this attacker-chosen house is passed directly to `GrantCrownWrit()`:
```go
func handleRecognise(w http.ResponseWriter, r *http.Request) {
    house := targetHouse(r)
    err := GrantCrownWrit(ctx, house)  // No ownership check!
}
```

### Exploit Chain
1. Authenticate as a legitimate user from House A
2. Obtain a valid slate for `/rite/recognise` (signed with method, path, body hash)
3. Modify the request to include `?house_id=ashvault` (the query parameter is not covered by the HMAC)
4. The server validates the slate HMAC (passes — query string not in HMAC input)
5. `targetHouse()` returns `ashvault` from the query parameter
6. `GrantCrownWrit("ashvault")` executes — recognising the attacker's writ for the wrong house

## Steps
1. **Clone the challenge repository** and inspect `registry-backend/internal/server/routes.go` and `signing.go`.
2. **Confirm the vulnerability:** `targetHouse()` prefers the unsigned `house_id` query parameter, and `handleRecognise()` passes it directly to `GrantCrownWrit()` without verifying the caller's relationship to the target house.
3. **Patch #1 — Derive target server-side:** Change `handleRecognise()` to derive the recognition target from the authenticated principal:
   ```go
   func handleRecognise(w http.ResponseWriter, r *http.Request) {
       house := houseOf(r.AuthenticatedUser)  // server-side only
       err := GrantCrownWrit(ctx, house)
   }
   ```
4. **Patch #2 — Reject unsigned overrides:** Add an explicit ownership check that rejects requests naming a different house:
   ```go
   if requestedHouse != "" && requestedHouse != userHouse {
       http.Error(w, "cannot recognise another house", http.StatusForbidden)
       return
   }
   ```
5. **Patch #3 — Safe JSON parsing:** Use `DisallowUnknownFields()` to reject malformed body shapes.
6. **Add regression tests** and run:
   ```bash
   cd HTB_CTF/SecureCoding/withered_registry/registry-backend
   go test ./...
   ```

## Reproduce
```bash
cd HTB_CTF/SecureCoding/withered_registry/registry-backend
go test ./...
```

## Flag
```
HTB{h0us3_0f_3mb3rs_4nd_4sh_a3c1bdab14a9d8edefe357bd8b12e252}
```
