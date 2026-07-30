# Heavy is the Krown

## Category
Pwn / Linux kernel

## Summary
The initramfs loads `krown.ko` and exposes `/dev/krown` to uid 65534.  The driver manages 0x1f0-byte registry objects.  A type-1 object stores pointers to bound type-2 children, but `KROWN_BREAK` frees a child without removing existing parent references.  Reallocating the freed slot as a type-1 object lets the stale parent write to the new object's `ptr` field, converting the bug into arbitrary kernel read/write through `KROWN_WITNESS`/`KROWN_INSCRIBE`.

## Triage
- `run.sh`: QEMU x86_64, kernel 6.1.100, `+smep,+smap`, 256 MiB, initramfs, no `nokaslr` in provided args.
- `/init`: sets `kptr_restrict=2`, `dmesg_restrict=1`, loads `/lib/modules/krown.ko`, chmods `/sys/module/krown/sections` to `000`, then drops to uid 65534.
- `krown.ko`: not stripped; important handlers are `krown_alloc`, `krown_bind`, `krown_break`, `krown_examine`, `krown_impress`, `krown_witness`, `krown_inscribe`.
- Extracted kernel config shows `CONFIG_RANDOMIZE_BASE=y`, `CONFIG_SLAB_FREELIST_RANDOM=y`, `CONFIG_SLAB_FREELIST_HARDENED=y`.

## Vulnerability
1. Allocate type-1 parent and type-2 child.
2. `KROWN_BIND(parent, child)` stores the child pointer in the parent at `parent+0x50`.
3. `KROWN_BREAK(child)` clears the global registry entry and frees the child, but parent still has the pointer.
4. Allocate another type-1 object; it reuses the freed kmalloc-512 chunk.
5. Use `KROWN_IMPRESS(parent, index=0, off=0x10, len=8)` to write into the reallocated object at offset `0x10`, which is the type-1 arbitrary R/W base pointer.
6. Use `KROWN_INSCRIBE(fake)` to write to `fake->ptr`, or `KROWN_WITNESS(fake)` to read from it.

The final exploit leaks the live KASLR base with `sidt`: IDT vector 14 points to `asm_exc_page_fault` at kernel-base offset `0xe00be0`. It computes `modprobe_path = kernel_base + 0x174b380`, overwrites it with `/home/x`, triggers an unknown binary format from `/home/bad`, and the root-run helper copies `/flag.txt` to `/home/flag`.

## Reproduce
```bash
cd $'/home/kali/Documents/CNCC-2026/HTB_CTF/PWN/Heavy is the Krown\n/a2524535-e71a-4fb2-aed1-ab2d7de9c78d-1784742321'
./build_and_pack.sh
# qemu-system-x86_64 is not installed in this workspace, but when available:
qemu-system-x86_64 -nodefaults -display none -serial stdio \
  -cpu qemu64,+smep,+smap -kernel ./vmlinuz \
  -initrd ./derived-initramfs-with-exploit.cpio.gz \
  -append 'console=ttyS0 quiet loglevel=3 oops=panic panic=1 init=/init root=/dev/ram0' \
  -nographic -no-reboot -smp 2 -m 256M
# inside VM:
/exploit
```

`modprobe_path` without KASLR is `0xffffffff8284b380`; the final `exploit_kaslr` automatically bypasses KASLR using `sidt` and the fixed `asm_exc_page_fault` offset `0xe00be0`.

## Flag
```text
HTB{h34vy_15_th3_kr0wn_7h4t_w34r5_th3_w31gh7_0f_4uth0r17y}
```
