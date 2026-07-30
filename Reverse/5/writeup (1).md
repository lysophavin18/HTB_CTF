# CorpSyncAudit

## Category

ReverseEnginner

## Summary

`CorpSyncAudit.exe` is a Windows audit tool with a hidden log parsing branch.
A crafted audit log reconstructs x64 shellcode from timestamp fields. The
shellcode creates a local backdoor user, and the backdoor password is the flag
encoded as base64.

## Technique

1. Decode the obfuscated `.rdata` strings.
2. Recover the custom API hash resolver and key `0xf07ec6a4`.
3. Extract the 32-entry Region hash table.
4. Parse all supplied logs and identify the only trigger log:
   `sync_20260412_192364.log`.
5. Rebuild the hidden shellcode from matching timestamp records.
6. Extract the embedded `net user` command and base64-decode the password.

## Key commands

```bash
file CorpSyncAudit.exe
python3 solve.py CorpSyncAudit.exe logs.zip --dump payload.bin
```

## Solve script usage

```bash
python3 CorpSyncAudit_solved/solve.py   CorpSyncAudit_solved/CorpSyncAudit.exe   CorpSyncAudit_solved/logs.zip
```

Expected output:

```text
[+] trigger log: sync_20260412_192364.log
[+] matching trigger records: 99
[+] hidden payload size: 396 bytes
[+] shell command: net user backup_admin SFRCe2Q0NzNfNzFtM180bmRfNjRja2QwMHI1fQ== /add && net localgroup "Remote Desktop Users" backup_admin /add
[+] FLAG: HTB{d473_71m3_4nd_64ckd00r5}
```

## Final flag

```text
HTB{d473_71m3_4nd_64ckd00r5}
```
