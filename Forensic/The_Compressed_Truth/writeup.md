# The Compressed Truth

## Category
Forensics

## Summary
The evidence contained only Windows registry hives. The attacker's activity was reconstructed entirely from user `vmarr`'s `NTUSER.DAT` hive, focusing on 7-Zip's persisted history keys. 7-Zip records extraction paths, compression archives, file manager folder history, and working directories in the registry — all of which survived the attacker's cleanup attempts.

## Evidence Provided
- `C/Users/vmarr/NTUSER.DAT` — user registry hive
- `C/Users/vmarr/Documents/Registry/` — recovered directory structure (partial)
- No memory dump, no PCAP, no filesystem image

## Registry Key Analysis

### Step 1 — Extract the Hive
Use `python-registry` to parse the NTUSER.DAT hive:
```python
from Registry import Registry
reg = Registry.Registry("NTUSER.DAT")
```

### Step 2 — 7-Zip Extraction History
Key: `HKCU\Software\7-Zip\Extraction\PathHistory`

The `PathHistory` value lists all paths where 7-Zip extracted archives. This revealed:
```
C:\Users\vmarr\AppData\Local\Temp\writ\KeeFarce\
```

Identifying **KeeFarce** — a tool that extracts KeePass master passwords from process memory (MITRE ATT&CK T1555.005). The LastWrite timestamp of this key gives the extraction time.

**Answer 1:** `KeeFarce` (tool used for credential extraction)
**Answer 2:** `2026-06-18 13:15:15` (extraction timestamp from key LastWrite time)

### Step 3 — 7-Zip File Manager History
Key: `HKCU\Software\7-Zip\FM\FolderHistory`

Records browsed folders within 7-Zip's file manager. The most recent entry showed:
```
C:\Users\vmarr\Documents\Registry\oath_records_cinderbound_vol2.zip\oath_records_cinderbound_vol2\...
```

This indicates the attacker **browsed inside an archive** using 7-Zip's virtual filesystem, navigating to `saltoaths_secretive\` — revealing the archive filename and internal structure.

**Answer 3:** `C:\Users\vmarr\Documents\Registry\oath_records_cinderbound_vol2.zip\oath_records_cinderbound_vol2\saltoaths_secretive\`

### Step 4 — Staging Directory
Key: `HKCU\Software\7-Zip\FM\CopyHistory`

Shows the directory used as a staging/copy target during file operations:
```
c:\users\public\music\saltwork\
```

**Answer 4:** `c:\users\public\music\saltwork\` (staging directory for exfiltrated files)

### Step 5 — Compression Archive History
Key: `HKCU\Software\7-Zip\Compression\ArcHistory`

Records filenames of archives created by the user:
```
shardchain.tar
```

**Answer 5:** `shardchain.tar` (archive created for exfiltration)

### Step 6 — Additional Browsing History
Key: `HKCU\Software\7-Zip\FM\PanelPath0` (or similar panel path keys)

Show the directory trees the user navigated:
```
C:\Users\vmarr\Documents\Registry\shard_storage\ShardKeepass_FirstMark\
c:\users\vmarr\desktop\working\
```

These reveal the KeePass database location (`ShardKeepass_FirstMark`) and the attacker's working directory.

**Answer 6:** `C:\Users\vmarr\Documents\Registry\shard_storage\ShardKeepass_FirstMark\`
**Answer 7:** `c:\users\vmarr\desktop\working\`

## Key Forensic Artifacts Used

| Registry Key | Value | What It Reveals |
|---|---|---|
| `\Software\7-Zip\Extraction\PathHistory` | Multi-String | Extracted tool: KeeFarce |
| `\Software\7-Zip\FM\FolderHistory` | Multi-String | Browsed archive: `oath_records_cinderbound_vol2.zip` |
| `\Software\7-Zip\FM\CopyHistory` | Multi-String | Staging: `c:\users\public\music\saltwork\` |
| `\Software\7-Zip\Compression\ArcHistory` | Multi-String | Created archive: `shardchain.tar` |
| `\Software\7-Zip\FM\PanelPath0` | Multi-String | Final working directory |

## Reproduce
```bash
python3 -m venv /tmp/regvenv
/tmp/regvenv/bin/pip install python-registry
/tmp/regvenv/bin/python HTB_CTF/Forensic/The_Compressed_Truth/solve.py
```

## Answers
1. `KeeFarce`
2. `2026-06-18 13:15:15`
3. `C:\Users\vmarr\Documents\Registry\oath_records_cinderbound_vol2.zip\oath_records_cinderbound_vol2\saltoaths_secretive\`
4. `c:\users\public\music\saltwork\`
5. `shardchain.tar`
6. `C:\Users\vmarr\Documents\Registry\shard_storage\ShardKeepass_FirstMark\`
7. `c:\users\vmarr\desktop\working\`
