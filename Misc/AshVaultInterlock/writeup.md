# Ash-Vault Interlock

## Category
Misc / ICS (Industrial Control Systems) — Modbus/TCP + HMI

## Summary
An HMI and Modbus/TCP surface expose an Asterion AVX-470 interlock PLC controlling a brine vessel. The process starts unsafe (AUTO mode, tank full, pressure-high latch). By reading ladder logic (EWS-gated), switching to MANUAL via coils, draining/venting into the seal window, resetting the pressure latch under permissive conditions, and holding the seal command for ≥10 PLC scans, the AVX900 alarm reveals the checkpoint token.

## Targets (instance)
| Service | Endpoint |
|---------|----------|
| HMI (HTTP) | `http://154.57.164.75:30913` |
| Modbus/TCP | `154.57.164.75:30354` |

## Key recon

### HMI
```bash
curl -s http://HOST:HMI/status.json
curl -s -H 'X-Requested-With: AVX-HMI' \
        -H 'X-Engineering-Station: AVX-EWS-01' \
        http://HOST:HMI/ladder.txt
```

`/status.json` compact arrays:
- `p[]` — level%, pressure kPa, auto_level_raw, flows, motor, vibe, temp, agitation
- `o[]` — inlet, drain, vent, pump, seal
- `s[]` — manual, pressure_hi_latch, reset_permissive, seal_window, lt204_stuck, seal_token, bad_sequence
- `t[]` — seal_stable_scans, last_trip, plc_scan
- `a[]` — alarm strings (flag lives here as AVX900)

### Ladder access control
`ladder.txt` requires **both**:
1. `X-Requested-With: AVX-HMI` (HMI trust header)
2. `X-Engineering-Station: AVX-EWS-01` (trusted EWS identity from `hmi.js`)

### Coil map
| Coil | Name |
|------|------|
| 0 | AUTO_ENABLE |
| 1 | MANUAL_ARM |
| 2 | FV101 inlet |
| 3 | DV201 drain |
| 4 | PV301 vent |
| 5 | P401 recirculation pump |
| 6 | RESET_PRESSURE_LATCH_PULSE |
| 7 | ASH_VAULT_SEAL_CMD |

### Critical interlocks (from ladder)
**Reset permissive (RUNG 030):** MANUAL, inlet/drain/vent closed, pump ON, P ∈ [22,45] kPa, L ∈ [35,65]%

**Seal stable window (RUNG 052):** MANUAL, no latches, SEAL_CMD, valves closed, pump ON, P ∈ [28,36] kPa, L ∈ [38,54]%

**Seal proof (RUNG 054–055):** hold window 10 scans → OTL AVX900_SEAL_TOKEN_ALARM

**Traps:**
- SEAL while pressure_hi_latch or not MANUAL → BAD_SEQUENCE_LATCH
- RESET without permissive → BAD_SEQUENCE_LATCH
- AUTO + stuck LT204 raw (12% < 18) forces inlet open demand

## Steps
1. Confirm unsafe AUTO state via `/status.json`.
2. Fetch ladder with dual EWS/HMI headers; map coils and LIM bands.
3. Modbus write: MANUAL=1, AUTO=0, inlet=0, pump=1.
4. Open drain+vent; close vent once P≈34; close drain near L≈46%.
5. Ensure valves closed, pump on → `reset_permissive=1`.
6. Pulse coil 6 (reset) ON then OFF → clear pressure_hi_latch.
7. Assert coil 7 (seal); poll status until `t[0]≥10` / `s[5]=1`.
8. Read flag from alarm `AVX900 ... TOKEN HTB{...}`.

## Reproduce
```bash
python3 HTB_CTF/Misc/AshVaultInterlock/solve.py \
  --hmi http://154.57.164.75:30913 \
  --modbus 154.57.164.75:30354
```

## Flag
```
HTB{4sh_v4ult_1nt3rl0ck_s3aled_8daf480fcea3583ae2343e1965085bbb}
```

## Lessons (ICS CTF patterns)
1. **Dual plane:** HMI for observability/docs; fieldbus (Modbus) for actuation.
2. **Don’t brute seal** — ladder interlocks punish out-of-sequence commands.
3. **Process dynamics matter** — drain/vent timing; seal band tighter than reset band.
4. **Hidden eng docs** often behind client headers spoofable from JS constants.
5. **Latches + permissives + timers** are the real “crypto” of ICS challenges.
