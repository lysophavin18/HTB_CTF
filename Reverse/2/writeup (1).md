# Ringtrue

## Category

ReverseEnginner

## Summary

`ringtrue` is a 64-bit Linux ELF PIE executable. It presents a fake relic console that asks for eight tone samples. The samples are checked by a small integer neural network embedded directly in the binary. Matching the reference output unlocks an XOR-encrypted vow.

Final flag:

```text
HTB{h3y_s1gn3t_1_4m_y0ur_k1ng}
```

## Triage

```bash
file ringtrue
sha256sum ringtrue
strings -a -n 4 ringtrue
readelf -sW ringtrue | grep -E 'dense|main|ECHO_S|L[0-2]_[WB]|VOW'
objdump -d -Mintel ringtrue
```

Useful results:

```text
ringtrue: ELF 64-bit LSB pie executable, x86-64, dynamically linked, not stripped
SHA-256: 8014ba38b5203ab41d8b442af1f380af38ca57fcae676e8788aba743b17d9129
```

The symbol table exposes the important arrays:

```text
dense      @ 0x1309
ECHO_S     @ 0x5060
L0_W/L1_W/L2_W
L0_B/L1_B/L2_B
VOW_CIPHER @ 0x5030
VOW_LEN    @ 0x5020
```

## Technique

The binary parses exactly eight decimal integers using:

```text
%d %d %d %d %d %d %d %d
```

The `dense` function performs an 8-by-8 signed-int8 matrix multiply plus int32 bias. `main` applies this network:

```text
h0 = leaky(L0_W * x  + L0_B)
h1 = leaky(L1_W * h0 + L1_B)
y  =       L2_W * h1 + L2_B
```

The activation is:

```text
leaky(v) = v      if v >= 0
leaky(v) = 2 * v  if v < 0
```

The output must match `ECHO_S` exactly:

```text
[1542223, 574187, -2694563, -3518303, 383776, 576877, 2637871, -2518822]
```

Solving the resulting piecewise-linear equations recovers the eight tones:

```text
83 97 108 116 67 114 119 110
```

These bytes spell:

```text
SaltCrwn
```

After a successful match, the program casts the eight tones to bytes, appends a 32-bit zero block counter, hashes that 12-byte value with SHA-256, and XORs the digest with `VOW_CIPHER`.

## Solve script

```bash
python3 solve.py ./ringtrue
```

Expected output:

```text
[+] tones: 83 97 108 116 67 114 119 110
[+] voice: SaltCrwn
[+] FLAG: HTB{h3y_s1gn3t_1_4m_y0ur_k1ng}
```

You can also verify against the original executable:

```bash
python3 solve.py ./ringtrue --run
```

or manually:

```bash
printf '83 97 108 116 67 114 119 110\n' | ./ringtrue
```

## Flag

```text
HTB{h3y_s1gn3t_1_4m_y0ur_k1ng}
```
