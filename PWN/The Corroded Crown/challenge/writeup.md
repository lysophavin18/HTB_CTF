# The Corroded Crown

## Category
Pwn

## Summary
Heap menu challenge on the provided GLIBC 2.31 runtime. The binary is a 64-bit PIE executable using the bundled loader at `./glibc/ld-linux-x86-64.so.2`; `checksec` reports Full RELRO, stack canary, PIE, executable stack, and RWX segments. The exploit does not need a code pointer or stack corruption. Instead, it abuses heap metadata after a use-after-free.

The root bug is in the destroy/inspect/inscribe workflow: `destroy_relic()` frees the selected heap chunk and marks the shelf empty, but the stale pointer and size remain in the global shelf table. `inspect_relic()` and `inscribe_relic()` can still operate on that stale entry, giving a UAF read and UAF write. A freed large chunk leaks libc through the unsorted bin, and a freed small chunk gives a tcache-poisoning primitive. The final overwrite replaces `__free_hook` with `system`, then freeing a chunk containing `/bin/sh` spawns a shell and reads the flag.

## Challenge Files
- `corroded_crown` — vulnerable ELF, not stripped, RUNPATH set to `./glibc/`.
- `glibc/libc.so.6` and `glibc/ld-linux-x86-64.so.2` — provided runtime used by the exploit.
- `exploit.py` — pwntools exploit with local and remote modes.

## Steps
1. **Confirm the primitive.** The menu exposes four operations: forge, inscribe, inspect, and destroy. After a relic is destroyed, the message says the relic crumbles but "the mark lingers", matching the stale-pointer behavior. Because inspect and inscribe do not reject the freed slot, the old pointer can be read from and written to after `free()`.

2. **Leak libc from the unsorted bin.** Allocate a `0x500` chunk and a small guard chunk so the large chunk will not merge into the top chunk. Free the `0x500` chunk, then inspect the freed slot. The first qword is the unsorted-bin `fd`, which points to `main_arena+96`. For the bundled libc, the exploit uses:
   - `main_arena+96 = libc + 0x1ecbe0`
   - `__free_hook = libc + 0x1eee48`

3. **Poison tcache.** Allocate two `0x30` chunks and free both. Use the UAF write on the most recently freed chunk to overwrite its tcache `fd` with the computed `__free_hook` address.

4. **Overwrite the hook.** Allocate twice from the poisoned `0x40` tcache bin. The second allocation returns a pointer overlapping `__free_hook`; write the resolved `system` address there.

5. **Trigger command execution.** Allocate a new chunk, write `/bin/sh\x00`, and destroy it. The program calls `free(chunk)`, which now dispatches to `system("/bin/sh")`. The exploit then sends `cat flag.txt 2>/dev/null || cat /flag* 2>/dev/null || id` and extracts the first flag-looking token from the output.

## Reproduce
```bash
cd "/home/kali/Documents/CNCC-2026/HTB_CTF/PWN/The Corroded Crown/challenge"
python3 -m py_compile exploit.py
python3 exploit.py
# remote: python3 exploit.py REMOTE HOST=<host> PORT=<port>
```

Expected successful output includes the unsorted-bin leak, computed libc base, `system`, `__free_hook`, and then a line formatted as:

```text
[+] FLAG: HTB{...}
```

## Flag
```text
HTB{th3_cr0wn_h45_b33n_p01s0n3d_cc4ecdfa75335fc593e9fa5394829b64}
```
