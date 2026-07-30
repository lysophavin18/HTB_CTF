# Proofmark

## Category
Mobile / Reverse Engineering

## Summary
Proofmark is a Godot 4 Android game.  The Android layer is mostly Godot glue;
the challenge logic lives in a native GDExtension library named
`libproofmark.x86_64.so` / `libproofmark.arm64.so`.  Reversing the native code
shows a one-shot `Proofmark.reseal()` path that validates a 16-byte certificate,
runs it through a tiny custom VM to derive a seed, burns a PRNG state, and XORs
an encrypted flag blob.

## Steps
1. Extracted `proofmark.apk` from `mobile_proofmark.zip` and confirmed package
   `org.saltcrown.proofmark`.
2. Identified the Godot export and native extension library:
   `libproofmark.x86_64.so`.
3. Located the exposed native class/method strings: `Proofmark` and `reseal`.
4. Recovered the certificate accepted by the assay:
   ```text
   ints: 83, 67, 55, 462
   bytes: 530000004300000037000000ce010000
   ```
5. Reimplemented the VM bytecode from `.rodata`; hashing the certificate yields
   seed `0x71d3a101`.
6. Reimplemented the PRNG using constants `0x85ebca6b` and `0xc2b2ae35`, applied
   the `0x124f80` burn-in, then decrypted the 28-byte encrypted flag blob.

## Reproduce
```bash
cd /home/kali/Documents/CNCC-2026/HTB_CTF/Mobile/Proofmark
python3 solve.py
```

Expected output:
```text
certificate ints: (83, 67, 55, 462)
seed: 0x71d3a101 (1909694721)
[+] FLAG: HTB{p3rf3ct_f4c3_tru3_sp1n3}
```

## Flag
HTB{p3rf3ct_f4c3_tru3_sp1n3}
