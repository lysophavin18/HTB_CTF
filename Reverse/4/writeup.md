# Cinder Engine

## Category

ReverseEnginner

## Summary

`cinder` is a stripped AArch64 ELF. The native code is a custom VM interpreter; the actual challenge logic is bytecode embedded in `.rodata`.

The firmware reads a 32-byte voice, encrypts it with a small SPN cipher, compares the result with a stored target, and only then prints the flag by XORing the original voice with a final mask.

## Technique

The VM instruction format is 4 bytes wide:

```text
byte 3          opcode
byte 2 high     destination register
byte 2 low      source register A
bytes 0..1      immediate / address
byte 0 low      source register B for binary register operations
```

The relevant firmware tables are:

```text
0x10c4  256-byte S-box
0x11c4  9 round keys, 32 bytes each
0x12e4  32-byte target ciphertext
0x1304  26-byte flag XOR mask
```

The validator performs:

```text
state = input
state ^= key[0]

for round in 1..8:
    state = sbox[state]
    state = linear_xor_layer(state)
    state ^= key[round]

accept if state == target
```

The linear layer is xor-only, so the solve script builds its 32x32 binary matrix by running basis vectors through the recovered VM bytecode, inverts that matrix, then decrypts the target backwards through the 8 rounds.

## Key commands

```bash
file cinder
llvm-objdump -d cinder
python3 solve.py ./cinder
```

## Solve script usage

```bash
python3 ReverseEnginner/CinderEngine/solve.py ReverseEnginner/CinderEngine/cinder
```

Expected output:

```text
[+] voice hex: 83efaaac9b9a46fbfe0cb665e082127080782320d51c1d134f5bcd157abaf50f
[+] FLAG: HTB{c1nd3r_3ng1n3_unw0und}
```

## Final flag

```text
HTB{c1nd3r_3ng1n3_unw0und}
```
