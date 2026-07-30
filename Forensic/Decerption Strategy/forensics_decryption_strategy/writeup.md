# Deception Strategy

## Category
Forensics / Malware

## Summary
The host artifacts show a Discord DLL side-loading attack. `Discord.exe` (PID 7664) loaded a malicious `d3d11.dll` from its local `app-1.0.9243` directory instead of the legitimate system `d3d11.dll`. The malicious DLL uses clipboard capture (MITRE T1115) to steal cryptocurrency wallet seeds, derives an RC4 key from a 16-byte registry value, and exfiltrates encrypted data to a fake Discord C2 host `discord-cdn.com` resolving to `203.49.53.184`.

## Evidence Files
- `Logfile.PML` — Procmon boot log
- `C.zip` — collected host files (contains the malicious DLL at `C/Users/admin/.../d3d11.dll`)
- `network.pcap` — network capture (HTTP POSTs to C2)

## Detailed Analysis

### Step 1 — Procmon Analysis
Parse `Logfile.PML` using `procmon-parser`. Filter for `Discord.exe` activity and look for DLL load events from non-standard paths:

```bash
procmon-parser Logfile.PML | grep -i "discord.*dll" | grep -v "SysWOW64\|system32"
```

Key finding: `Discord.exe` PID 7664 loads `C:\Users\admin\AppData\Local\Discord\app-1.0.9243\d3d11.dll` at Unix epoch `1782570491.319040`.

**Answer 1:** `Discord.exe` (process name)
**Answer 2:** `1782570491.319040` (DLL load timestamp)

### Step 2 — Malicious DLL Extraction and Analysis
Extract `d3d11.dll` from `C.zip`:

```bash
7z x C.zip -o/tmp/extracted
file /tmp/extracted/d3d11.dll  # UPX compressed
upx -d /tmp/extracted/d3d11.dll -o/tmp/upx_out/d3d11_unpacked.dll
```

**UPX unpacking:** The DLL is packed with UPX. After unpacking:
- Export table shows only one export: `D3D11CreateDevice` (legitimate-looking export name)
- Strings reveal clipboard access APIs (`GetClipboardData`, `OpenClipboard`, `CloseClipboard`)
- Strings show mutex name: `Local\DiscordRuntimeCache`

**Answer 3:** `D3D11CreateDevice` (only exported function)
**Answer 5:** `Local\DiscordRuntimeCache` (mutex name)

### Step 3 — Registry Analysis
Procmon registry activity shows the DLL reading:
```
HKCU\Environment\SessionToken = 1aa3a658ce2c4a4258983eba1853f08c
```

This 16-byte hex value is the **RC4 key seed** used to encrypt exfiltrated data.

**Answer 4:** `1aa3a658ce2c4a4258983eba1853f08c` (registry value / RC4 key)

### Step 4 — Network Traffic Analysis
In `network.pcap`, the infected machine makes HTTP POSTs to:
- Host: `discord-cdn.com` (resolves to `203.49.53.184`)
- Path: `/api/webhooks/...`
- Body: base64-encoded, RC4-encrypted clipboard data

**Answer 7:** `203.49.53.184` (C2 IP address)

### Step 5 — Decrypt Exfiltrated Data
Using the recovered RC4 key `1aa3a658ce2c4a4258983eba1853f08c`, decrypt the POST bodies:

```python
import base64, struct
from Crypto.Cipher import ARC4

key = bytes.fromhex("1aa3a658ce2c4a4258983eba1853f08c")
for pkt in captured_packets:
    body = pkt.http.file_data
    data = base64.b64decode(body)
    cipher = ARC4.new(key)
    plaintext = cipher.decrypt(data)
    print(plaintext)
```

The decrypted data contains a cryptocurrency wallet seed phrase:
```
glow fix connect talon title risk barrel marine truth disease garbage cheese
```

**Answer 8:** `glow fix connect talon title risk barrel marine truth disease garbage cheese` (recovered seed phrase)

### Step 6 — MITRE ATT&CK Mapping
The attack maps to:
- **T1115** — Clipboard Data (collection technique)
- **T1574.002** — DLL Side-Loading (defense evasion)
- **T1041** — Exfiltration Over C2 Channel (exfiltration)

**Answer 6:** `T1115` (MITRE ATT&CK ID for clipboard capture)

## Reproduce
```bash
python3 "HTB_CTF/Forensic/Decerption Strategy/forensics_decryption_strategy/solve.py"
```

## Answers Summary
1. `Discord.exe` — Process loading the malicious DLL
2. `1782570491.319040` — Timestamp of DLL side-load
3. `D3D11CreateDevice` — DLL's only export function
4. `1aa3a658ce2c4a4258983eba1853f08c` — Registry-stored RC4 key
5. `Local\DiscordRuntimeCache` — Mutex name used by malware
6. `T1115` — MITRE ATT&CK technique for clipboard capture
7. `203.49.53.184` — C2 server IP address
8. `glow fix connect talon title risk barrel marine truth disease garbage cheese` — Recovered wallet seed phrase
