# The Counting House

## Category
Crypto / Quantum

## Summary
Eastreach runs a sealed-bid auction protected by quantum notes (CSS subspace states) and a multi-round Bell-state seal-check. To win, four sub-challenges must be solved in sequence: (1) forge a valid bearer note for the seat deposit, (2) read the sealed bid book by measuring work-tape qubits in the computational basis, (3) pass 24 rounds of the Bell-state seal-check (same quantum protocol as *The Coin That Won't Land*), and (4) forge a second note whose value equals the highest observed bid and submit it as settlement payment.

## Server Endpoints
- `POST /api/enter` — submit a quantum circuit producing a bearer note of a given value
- `GET /api/book` — returns the sealed bid book (encoded in work-tape qubits)
- `POST /api/seal-check` — initiate a Bell-state challenge round
- `POST /api/settle` — submit the winning forged note to claim settlement

## Forging Quantum Notes (CSS Subspace States)

A note of value `v` is the CSS subspace state `|A_v⟩`, where `A_v = ker(H_v)` and `H_v` is a parity-check matrix built from SHA-256 digests:

```python
def build_note(v):
    rows = []
    i = 0
    while len(rows) < 4:
        h = sha256(f"eastreach-note-v{v}-{i}".encode())
        row = bits_from_last_byte(h.digest())  # last byte = row vector
        if row not in rows and row.any():       # require independent non-zero rows
            rows.append(row)
        i += 1
    H = np.array(rows)  # 4×? parity-check matrix
    A = nullspace(H)    # CSS subspace = ker(H)
    return build_circuit(A)  # RREF pivot qubits in |+⟩ + CNOTs for free-column parity
```

The key implementation detail: the note scheme uses the **last** byte of the SHA-256 digest (not the first byte). Using the first byte produces an incorrect parity-check matrix that fails server verification.

## Steps

### Step 1 — Forge the Entry Note
Build the CSS subspace state `|A_v⟩` for `v = 50` (seat deposit). The circuit preparation:
1. Compute `H_v` from 4 independent SHA-256 rows
2. Compute the RREF of `H_v` to identify pivot and free columns
3. Place pivot qubits in `|+⟩` state
4. Apply CNOTs from pivot qubits to free-column qubits to entangle the full codeword space
5. `POST /api/enter` with the circuit — server verifies `|A_v⟩` is valid and registers the seat

### Step 2 — Read the Sealed Bid Book
The bid book encodes each bidder's value as qubits on a "work tape":
- Bit value `0` → encoded in computational (Z) basis as `|0⟩`
- Bit value `1` → encoded in Z basis as `|1⟩`
- Some decoy qubits are encoded in X basis to confuse tampering

By measuring **every work-tape qubit in the Z basis** over multiple shots, Z-encoded bits return consistent values (majority vote), while X-encoded bits return random 50/50 distributions. The consistent bits reconstruct the full bid book, revealing the highest bid.

```python
measurements = []
for shot in range(10):
    raw = measure_book_qubits(basis='Z')
    measurements.append(raw)

# Majority vote per qubit position
book = [Counter(pos).most_common(1)[0][0] for pos in zip(*measurements)]
highest_bid = decode_integer(book)
```

### Step 3 — Pass the Bell-State Seal-Check
Identical to *The Coin That Won't Land*: 24 rounds where each round requires revealing the correct measurement outcome for a Bell state `|Φ+⟩` under either Z or X basis challenge. See that challenge's writeup for the full protocol. Prepare `|Φ+⟩` for all strands, peek at the kept qubit in the challenge basis, and submit the matching values.

### Step 4 — Forge the Settlement Note
Build `|A_v⟩` for `v = max_bid` (the highest bid observed in Step 2), then `POST /api/settle` with that circuit and value. The server accepts the forged note as valid payment and releases the flag.

## Implementation Note
The server's CSS note scheme uses the **last byte** of the SHA256 digest as the parity-check row; using the first byte produces a different nullspace that fails verification. This was discovered empirically by testing both byte positions during development.

## Reproduce
```bash
python3 /home/kali/Documents/CNCC-2026/HTB_CTF/TheCountingHouse/solve.py
```

Expected output:
```text
[+] forged entry note for v=50
[+] seated at auction
[+] recovered bid book, highest bid = 1337
[+] seal-check round 1/24: passed
[+] seal-check round 24/24: passed
[+] forged settlement note for v=1337
[+] settled
[+] FLAG: HTB{...}
```

## Flag
```
HTB{f0rg3d_r34d_4nd_s3ttl3d_t0_th3_s1lv3r_9cfaac1748ba985a17bb7ab4236b9993}
```
