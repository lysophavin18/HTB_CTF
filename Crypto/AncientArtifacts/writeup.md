---
title: "Ancient Artifacts"
ctf: "HTB CTF / Crownspire"
date: 2026-07-29
category: crypto
difficulty: medium
flag_format: "HTB{...}"
author: "CNCC-2026"
---

# Ancient Artifacts

## Category
Crypto

## Summary
A remote service hides a 128-bit secret behind `zlib.adler32`, leaks a salted Adler-32, then accepts integers that must all collide on that Adler value and jointly satisfy two CRC-32 conditions (concat + XOR). Recover `h` by reversing Adler-32 over known salts, forge fixed-length decimal Adler preimages, and solve both CRC constraints as one 64-bit GF(2) linear system over same-length block choices. Blast the menu submissions in one TCP write to beat the 30s alarm.

## Challenge

> Years of decrees, ledgers, and witness rolls have been packed into an aging archive beneath Crownspire. The records remain unreadable at first glance, yet every archive leaves traces of its own construction. Recover the hidden truth before it is buried forever.

**Files:** `server.py`  
**Remote (spawned):** `154.57.164.71:31542`

### Server logic (abbreviated)

```python
num = secrets.randbits(128)
h = zlib.adler32(str(num).encode())

your_salt = int(input("your salt: "))   # must be >= 128 bits
salted = zlib.adler32((str(my_salt) + str(num) + str(your_salt)).encode())
print(f"{my_salt = }")
print(f"{salted = }")

# menu: collect distinct nums with adler32(str(n)) == h
# then:
assert zlib.crc32("".join(map(str, nums)).encode()) == h
assert reduce(xor, [zlib.crc32(str(n).encode()) for n in nums]) == h
print(open("flag.txt").read())
```

`signal.alarm(30)` limits the whole session.

## Solution

### Step 1 — Recover `h` from the salted Adler-32

Adler-32 maintains two running sums `(A, B)` mod `65521` and is **byte-wise reversible**:

```python
# reverse one byte of adler state
b = (b - a) % MOD
a = (a - c) % MOD
```

Given:

```text
salted = adler32( str(my_salt) || str(num) || str(your_salt) )
```

1. Peel the known suffix `str(your_salt)` → state after `P||X`.
2. From the known prefix state after `P = str(my_salt)`, search digit length `L` (typically 38–39 for a 128-bit int) for a decimal string realizing the mid-state transition.
3. That string has the same Adler-32 as `str(num)` → target **`h`**.

### Step 2 — Forge Adler-32 decimal preimages of `h`

For fixed length `L`, Adler on ASCII digits is two linear constraints on digit values (byte-sum and weighted sum). Using 5+5 digit tables and a random middle, generate many distinct `L`-digit integers `n` with:

```text
adler32(str(n)) == h
```

### Step 3 — Meet both CRC-32 conditions via GF(2)

Need simultaneously:

```text
crc32(str(n1)||str(n2)||…||str(nk)) == h
crc32(str(n1)) ⊕ … ⊕ crc32(str(nk)) == h
```

CRC-32 is **affine over GF(2)** on message bits. Pack collisions into `k ≥ 64` same-length pairs `(A_i, B_i)`. Choosing block `i` as `A_i` or `B_i` is a bit `x_i ∈ GF(2)`. Both concat-CRC and XOR-of-CRCs are affine in `x`. Build the 64×k system from single-slot flips and solve; emit the chosen blocks.

### Step 4 — Beat the 30s alarm

Per-number menu RTT exceeds the alarm. After the first menu prompt, send the entire dialogue in **one write**:

```text
1\n<n1>\n1\n<n2>\n...\n2\n
```

## Reproduce

```bash
# Offline crypto self-test
python3 HTB_CTF/Crypto/AncientArtifacts/solve.py --selftest

# Local server
python3 HTB_CTF/Crypto/AncientArtifacts/solve.py \
  --local HTB_CTF/Crypto/AncientArtifacts/crypto_ancient_artifacts/server.py

# Live instance
python3 HTB_CTF/Crypto/AncientArtifacts/solve.py \
  --host 154.57.164.71 --port 31542
```

Example remote output:

```text
[+] recovered h=0x9ec507f6 L=39 in 0.01s
[+] forged 64 numbers in 0.11s
[+] blasted 64 submissions (2690 bytes)
HTB{zl1b_func710n5_r34lly_5houldn7_b3_us3d_1n_cryp70!}
[+] FLAG: HTB{zl1b_func710n5_r34lly_5houldn7_b3_us3d_1n_cryp70!}
```

## Key takeaways

| Idea | Why it matters |
|------|----------------|
| Adler-32 is reversible / combinable | Salted hash still leaks `h` with known prefix/suffix |
| Adler on digits = 2 linear constraints | Easy many-preimage search at fixed length |
| CRC-32 is GF(2)-affine on bits | Concat + XOR conditions → one linear system |
| Same-length blocks | Choice bits superpose cleanly in concat CRC |
| Blast I/O | `signal.alarm(30)` kills chatty exploits |

## Flag

```
HTB{zl1b_func710n5_r34lly_5houldn7_b3_us3d_1n_cryp70!}
```
