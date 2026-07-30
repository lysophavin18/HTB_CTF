# SaltCrown

## Category
Mobile / Reverse Engineering

## Summary
SaltCrown is a Godot Android game using C# / Mono plus a native GDExtension.
The C# gameplay calls a native `AshVault.admit_bucket` routine in
`libashvault.android.template_release.x86_64.so`.  The native routine computes
phase buckets from `assets/rubbings/ashvault.dat`.  Repeating the correct choke
sequence produces a seed that decrypts the sealed payload.

## Steps
1. Extracted `SaltCrown.apk` and identified the Godot/C# structure.
2. Decompiled `SaltCrown.dll` to find the bell/strike-plate mechanics and native
   `AshVault` interface.
3. Reversed `libashvault.android.template_release.x86_64.so`, especially
   `admit_bucket`, which builds a 64-word wear lattice using FNV-like hashing
   and 0x1000 diffusion rounds.
4. Ported the native bucket algorithm to Python and computed the eight phase
   buckets:
   ```text
   [149, 84, 104, 178, 26, 6, 101, 234]
   ```
5. Brute-forced repeated choke combinations and found the valid sequence:
   ```text
   (3, 4, 5, 6, 7)
   ```
6. This produced seed `0x75f944d2`, which decrypts the sealed payload.

## Reproduce
```bash
cd /home/kali/Documents/CNCC-2026/HTB_CTF/Mobile/SaltCrown
python3 solve.py
```

Expected output:
```text
[+] phase buckets: [149, 84, 104, 178, 26, 6, 101, 234]
[+] biting chokes: (3, 4, 5, 6, 7)
[+] measured seed: 0x75f944d2
[+] FLAG: HTB{p3rf3ct_f4c3_wr0ng_sp1n3}
```

## Flag
HTB{p3rf3ct_f4c3_wr0ng_sp1n3}
