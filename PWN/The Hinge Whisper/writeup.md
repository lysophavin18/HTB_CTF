# The Hinge Whisper

## Category
Pwn

## Summary
`service_hatch()` leaks the address of a stack buffer and then reads `0x50` bytes into a `0x40`-byte buffer. The binary is a 64-bit PIE executable, not stripped, with Full RELRO, no stack canary, an executable stack, and RWX segments. Because NX is effectively absent, the exploit can place shellcode directly in the leaked stack buffer and overwrite the saved return address with the leaked buffer address.

The challenge also has CET notes (`SHSTK` and `IBT` shown by `checksec`), but the direct return-to-stack path still works in the provided runtime. No libc leak, ROP chain, or PIE base recovery is needed because execution returns to attacker-controlled shellcode on the stack.

## Challenge Files
- `the_hinge_whisper` — vulnerable ELF.
- `exploit.py` — pwntools exploit for local and remote targets.
- `core.*` — local crash artifacts from exploit development; not required for reproduction.

## Steps
1. **Triage the binary.** `file` identifies a 64-bit amd64 PIE executable. `checksec` shows Full RELRO, no canary, executable stack, RWX segments, `SHSTK`, and `IBT`.

2. **Identify the leak and overflow.** The program prints a line like `The keyway sits at: %p`, which is the address of the local input buffer. It then asks for the latch-key and performs the oversized read.

3. **Calculate the offset.** The local buffer is 0x40 bytes at `rbp-0x40`. The saved base pointer is 8 bytes after the buffer, so the saved return address is reached after `0x40 + 0x8 = 0x48` bytes.

4. **Build the payload.** The exploit assembles amd64 `/bin/sh` shellcode and pads it to `0x48` bytes, then appends `p64(leaked_buffer)`. The first instruction is `add rsp, 0x100`; after returning into the buffer, this gives the shellcode scratch space so its `push` instructions do not overwrite the shellcode bytes.

5. **Read the flag.** Once the shell starts, the exploit sends:
   ```bash
   echo PWNED; id; cat flag.txt /flag /flag.txt 2>/dev/null; exit
   ```
   It then extracts the first `HTB{...}`, `MPTC{...}`, `picoCTF{...}`, or `flag{...}` token from the output.

## Reproduce
```bash
cd "/home/kali/Documents/CNCC-2026/HTB_CTF/PWN/The Hinge Whisper"
python3 -m py_compile exploit.py
python3 exploit.py
# remote:
python3 exploit.py REMOTE HOST=<host> PORT=<port>
```

Expected successful output includes the leaked stack address, command output from the spawned shell, and:

```text
[+] FLAG: HTB{...}
```

## Flag
```text
HTB{th3_h1ng3_wh1sp3r5_t0_th0s3_wh0_l1st3n_169d68a1a3c6d1a69ffc52b062784ed5}
```
