# Overstrike

## Category
Mobile / Reverse Engineering

## Summary
Overstrike is a Godot 4 Android game using C# / Mono.  The real logic is in
`assets/.godot/mono/publish/x86_64/Overstrike.dll`.  The game checks whether a
64-bit `CarriedMark` maps to the hard-coded `WorldSeal` through a SplitMix64-like
function, then uses the recovered mark as the key seed to decrypt a sealed
record containing the flag.

## Steps
1. Extracted `Overstrike.apk` and located the main compiled C# assembly:
   `assets/.godot/mono/publish/x86_64/Overstrike.dll`.
2. Disassembled/reconstructed the relevant `GameState` logic from IL.
3. Found the seal check:
   `Mix(CarriedMark) == 0xd9a1bb0cabb52586`.
4. Reconstructed `Mix()` as a SplitMix64-style permutation:
   ```csharp
   x += 0x9e3779b97f4a7c15;
   x = (x ^ (x >> 30)) * 0xbf58476d1ce4e5b9;
   x = (x ^ (x >> 27)) * 0x94d049bb133111eb;
   x = x ^ (x >> 31);
   ```
5. Inverted the permutation to recover:
   `CarriedMark = 0xd7caad24dd98b676`.
6. Used the mark to decrypt the embedded 56-byte `SealedRecord`:
   - `seed = SHA256(le64(CarriedMark))`
   - keystream blocks: `SHA256(seed || le32(counter))`
   - plaintext: `SealedRecord XOR keystream`

## Reproduce
```bash
cd /home/kali/Documents/CNCC-2026/HTB_CTF/Mobile
python3 solve.py
```

Expected output:
```text
[+] forged CarriedMark: 0xd7caad24dd98b676 (15549431037298259574)
[+] FLAG: HTB{0v3rstr1k3_r3cut_th3_w0rld_s34l_by_f0rg1ng_th3_mark}
```

## Flag
HTB{0v3rstr1k3_r3cut_th3_w0rld_s34l_by_f0rg1ng_th3_mark}
