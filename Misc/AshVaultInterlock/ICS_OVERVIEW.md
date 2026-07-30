# ICS / Modbus CTF — Learning Overview (Ash-Vault Interlock)

Saved reference for future industrial-control CTF challenges.

---

## 1. What “ICS” challenges usually are

You are not hacking a website in the classic sense. You are operating a **simulated plant**:

| Layer | Role | Typical protocol |
|-------|------|------------------|
| **HMI** | Operator view, trends, alarms, sometimes docs | HTTP/WS |
| **PLC** | Logic, interlocks, latches, timers | Ladder / IL |
| **Fieldbus** | Read sensors / write actuators | **Modbus/TCP**, S7, DNP3, OPC UA |
| **Process model** | Tank levels, pressure, flows evolve over time | Physics sim |

**Goal pattern:** move the process from an unsafe/stuck state into a **permissive window**, satisfy **interlocks**, hold a command long enough for a **timer/counter**, then harvest a flag from an **alarm**, register, or file.

---

## 2. Modbus/TCP crash course

### Framing
```
[ Transaction ID 2B ][ Protocol ID 2B = 0 ][ Length 2B ][ Unit ID 1B ][ PDU... ]
```

### Function codes you need
| FC | Name | Use |
|----|------|-----|
| 01 | Read Coils | Digital outputs / command bits |
| 02 | Read Discrete Inputs | Status bits (often read-only image) |
| 03 | Read Holding Registers | Setpoints, analogs (16-bit) |
| 04 | Read Input Registers | Sensor values |
| **05** | **Write Single Coil** | ON=`0xFF00`, OFF=`0x0000` |
| 06 | Write Single Register | Analog command |
| 0F/10 | Write multiple | Batch |

### Minimal Python write-coil
```python
import socket, struct
def write_coil(host, port, addr, value, unit=1):
    tid = 1
    payload = 0xFF00 if value else 0x0000
    pdu = bytes([5]) + struct.pack(">HH", addr, payload)
    req = struct.pack(">HHHB", tid, 0, len(pdu)+1, unit) + pdu
    with socket.create_connection((host, port), timeout=3) as s:
        s.sendall(req)
        return s.recv(4096)
```

### Tools
- `pymodbus` / `modbus-cli` / `msf` Modbus modules
- Wireshark filter: `tcp.port == 502` (or challenge port)
- Always confirm **which port is Modbus vs HMI** (they differ on CTF instances)

---

## 3. Ladder-logic mental model

Ladder is boolean logic drawn as rungs:

| Symbol | Meaning |
|--------|---------|
| `--\| \|--` XIC | True when bit is 1 (examine if closed) |
| `--\|/\|--` XIO | True when bit is 0 |
| `-(OTE)-` | Output energize (follows rung) |
| `-(OTL)-` | Output latch (stays 1 until OTU) |
| `-(OTU)-` | Output unlatch |
| `LIM lo src hi` | Inclusive range check |
| `CTU PRE n` | Count up; DN when ACC ≥ PRE |
| `ONS` | One-shot (single scan) |
| BST/NXB/BND | Parallel branches (OR) |

### Interlock vocabulary
- **Permissive** — conditions that must be true before a dangerous action is allowed
- **Latch** — fault that sticks until a qualified reset
- **Seal / prove timer** — must hold healthy conditions for N scans
- **Bad sequence** — command issued in wrong mode/order → trip
- **AUTO vs MANUAL** — AUTO runs recipe demands; MANUAL honors operator coils

**Ash-Vault example chain:**
```
unsafe AUTO → MANUAL + close inlet
→ drain/vent into band
→ RESET only if permissive
→ SEAL only if window + no latches
→ hold 10 scans → AVX900 token
```

---

## 4. Recon checklist (do this every ICS box)

1. **HTTP surface**
   - `/`, `/status`, `/status.json`, `/api/*`, `/static/*.js`
   - Fuzz: `/ladder.txt`, `/plc`, `/tags`, `/alarms`, `/docs`, `/export`
2. **JS constants**
   - Header names, trusted station IDs, tag maps, alarm regexes (`AVX900`)
3. **Auth/header gates**
   - Spoof HMI + engineering workstation headers found in JS
4. **Port split**
   - One port HMI, one Modbus (or both on 502)
5. **Map tags**
   - Coils = commands; discrete inputs = status; registers = analogs
6. **Read ladder/docs before writing**
   - Blind coil flipping often sets **bad_sequence** latches

---

## 5. Exploitation playbook

### A. Stabilize / take control
```
MANUAL=1, AUTO=0
Cancel dangerous AUTO demands (inlet forced open, etc.)
```

### B. Drive process into window
- Use **drain** to lower level, **vent** to lower pressure, **inlet** to raise level
- Prefer **short pulses** near the band — overshoot is common
- Keep required auxiliaries ON (e.g. recirculation pump)

### C. Clear latches under permissive
```
if reset_permissive:
    pulse RESET  (ON → short wait → OFF)
else:
    do NOT pulse  # sets bad_sequence on many PLCs
```

### D. Assert final command and hold
```
SEAL=1 while window true for N scans
poll alarms / discrete "token" bit / status.json
```

### E. Recover from bad_sequence
- Usually need valid reset permissive again, then reset pulse
- Sometimes full process re-entry (close valves, re-band)

---

## 6. Ash-Vault numbers (reference)

| Check | Level % | Pressure kPa | Other |
|-------|---------|--------------|-------|
| Reset permissive | 35–65 | 22–45 | MANUAL, valves closed, pump ON |
| Seal window | 38–54 | 28–36 | + SEAL_CMD, no latches |
| Seal prove | — | — | 10 scans (`t[0]`) |
| Solved state | ~45.5 | ~32.0 | token alarm active |

**Initial trap:** AUTO + LT204 stuck raw 12% → inlet stays open → level stuck high.

---

## 7. Flag locations in ICS CTFs

- Alarm table / HMI banner (`AVX900 ... TOKEN HTB{...}`)
- Holding register ASCII
- Coil/discrete “flag ready” + file on HMI
- Historian / trend export
- PLC program comment or ladder export itself

Always poll **after** the timer completes — flag may appear only then.

---

## 8. Safety mindset (even in CTF)

Real ICS rules that CTFs teach deliberately:

1. Never bypass latches without permissives
2. Mode discipline (AUTO/MANUAL) before actuating
3. Sequence matters more than “all bits ON”
4. Observe → understand logic → act → verify

That discipline is exactly what scoring scripts check.

---

## 9. Quick command card

```bash
# Status
curl -s http://HMI/status.json | jq .

# Ladder (Ash-Vault headers)
curl -s -H 'X-Requested-With: AVX-HMI' \
        -H 'X-Engineering-Station: AVX-EWS-01' \
        http://HMI/ladder.txt

# Solver
python3 solve.py --hmi http://HMI_HOST:PORT --modbus MB_HOST:PORT
```

---

## 10. Related skills to practice next

- S7comm / ISO-TPKT PLC reads
- OPC UA anonymous browse + write
- CTF “physical” puzzles (serial, BACnet, MQTT actuators)
- Parsing vendor ladder exports (Rockwell L5X, Siemens AWL)

---

*Derived from solving Ash-Vault Interlock with the community writeup methodology, validated live against HTB instance 154.57.164.75 (HMI :30913 / Modbus :30354).*
