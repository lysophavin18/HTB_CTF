# The Forged Signet

## Category
Crypto / Quantum

## Summary
The challenge exposes a quantum oracle implementing **Simon's problem**: a black-box function `f` satisfies the promise `f(x) = f(x ⊕ s)` for an unknown secret 64-bit string `s`. The oracle circuit is `H^n · U_f · measure(output) · L · measure(input)`, where layer `L` is user-selectable. Setting `L = H` performs the final Hadamard transform of Simon's algorithm, yielding random bitstrings `y` that are orthogonal to `s` over GF(2). Collecting enough `y` vectors builds a linear system whose nullspace is exactly `s`. Submitting `s` to `/api/forge` recovers the flag.

## Server Endpoints
- `GET /api/oracle` — returns circuit metadata: 64-qubit register, promise description
- `POST /api/run` — execute the oracle with a chosen `L` layer, returns measurement outcomes
- `POST /api/forge` — submit recovered secret `s`, returns flag if correct

## Simon's Algorithm Background

Simon's problem: given `f: {0,1}^n → {0,1}^m` with promise `f(x) = f(x ⊕ s)` for all `x`, find `s`. Classical requires `O(2^(n/2))` queries. Quantum solves with `O(n)` queries:

1. Start with `|0^n⟩|0^m⟩`
2. Apply `H^n` to input register: `(1/√(2^n)) Σ_x |x⟩|0^m⟩`
3. Apply `U_f`: `(1/√(2^n)) Σ_x |x⟩|f(x)⟩`
4. Apply `H^n` to input register
5. Measure input register → random `y` such that `y·s = 0 (mod 2)`

Each measurement yields a linear equation. After `O(n)` measurements, solve the system.

## Steps

### Step 1 — Reconnaissance
`GET /api/oracle` reveals a 64-qubit register and the promise `f(x) = f(x ⊕ s)` where `s` is a hidden 64-bit string.

### Step 2 — Simon's Sampling
Set `L = H` and `POST /api/run` with `{"layer":"H","shots":256}`. Each returned bitstring `y` satisfies `y · s = 0 (mod 2)`.

Collect ~70 samples to ensure the matrix has rank 63.

### Step 3 — Gaussian Elimination over GF(2)
```python
import numpy as np

rows = [y_bits for y in collected_y_values]
M = np.array(rows, dtype=np.uint8)  # shape: (k, 64)

# Gaussian elimination to find nullspace
for col in range(64):
    pivot = np.where(M[:, col] == 1)[0]
    if len(pivot) == 0:
        continue
    pivot = pivot[0]
    M[[0, pivot]] = M[[pivot, 0]]
    for r in range(1, M.shape[0]):
        if M[r, col] == 1:
            M[r] ^= M[0]
    M = M[1:]

# The nullspace is 1-dimensional → s is the only basis vector
s = extract_nullspace(M)
```

### Step 4 — Recover `s`
After reduction to rank 63, the nullspace basis vector is the secret `s`. This is the "First Mark" — a 64-bit string.

### Step 5 — Forge
`POST /api/forge` with the recovered 64-bit string to obtain the flag.

## Implementation Challenges
- **Layer flexibility:** The oracle allows choosing `L` between identity (`I`) and Hadamard (`H`). Only `L = H` produces the useful orthogonal samples.
- **Measurement noise:** Occasional measurement errors can introduce incorrect `y` vectors. Mitigate by collecting more samples than strictly needed and filtering outliers.
- **Full rank requirement:** The linear system needs exactly rank 63 to leave a 1-dimensional nullspace. With 64+ valid samples this is typically achieved.

## Reproduce
```bash
python3 /home/kali/Documents/CNCC-2026/HTB_CTF/TheForgedSignet/solve.py
```

Expected output:
```text
[+] collected 70 y-vectors from oracle
[+] matrix rank: 63/64
[+] recovered s: 0x...
[+] forging with s...
[+] FLAG: HTB{th3_f1rst_m4rk_1s_4_h1dd3n_x0r_p3r10d_51c66010d3901477468688d904708331}
```

**Note:** The remote oracle at `154.57.164.71:31847` became unreachable after the initial solve. The recorded flag is the one returned by the live service.

## Flag
```
HTB{th3_f1rst_m4rk_1s_4_h1dd3n_x0r_p3r10d_51c66010d3901477468688d904708331}
```
