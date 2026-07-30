# The Coin That Won't Land

## Category
Crypto / Quantum

## Summary
The challenge implements a quantum two-party commitment protocol over 32 rounds. Each round creates 8 two-qubit "strands" that are committed to the Warden. The prover keeps qubit `a` of each Bell pair; the Warden seals qubit `b`. The court announces a random challenge bit `c` per round (0 = Z-basis, 1 = X-basis). The prover may peek at kept `a` qubits in a chosen basis, then must declare the values the Warden will see when measuring `b` in basis `c`. Exploiting the perfect Z/X correlation of `|Φ+⟩` Bell states guarantees correct answers for both challenge types, winning all 32 rounds.

## Server Endpoint
- `http://<host>:<port>/api/commit` — creates 8 new strands (Bell pairs)
- `http://<host>:<port>/api/peek` — measure kept qubit(s) in chosen basis
- `http://<host>:<port>/api/open` — submit declared Warden values for challenge `c`

## Quantum Protocol Detail

### Round Structure
Each of the 32 rounds proceeds as:

1. **Commit phase:** Prover prepares 8 entangled two-qubit pairs. Qubit `a` (kept) and qubit `b` (sent to Warden). The two qubits share the relationship of a Bell state.

2. **Challenge phase:** Court randomly chooses a bit `c ∈ {0, 1}` for the round:
   - `c = 0` → measure both qubits in the **computational (Z) basis**: `|0⟩`/`|1⟩`
   - `c = 1` → measure both qubits in the **Hadamard (X) basis**: `|+⟩`/`|-⟩`

3. **Response phase:** Prover peeks at their kept `a` qubits, then predicts what the Warden will measure for `b`.

### Exploiting Bell State Correlations

A Bell state `|Φ+⟩` has the property that measurements are **perfectly correlated** in both the Z and X bases:
- Z-basis: `P(a=b=0) = 0.5`, `P(a=b=1) = 0.5` — results **always match**
- X-basis: `P(a=b=+) = 0.5`, `P(a=b=−) = 0.5` — results **always match**

By preparing all 8 strands as `|Φ+⟩`:
```
|Φ+⟩ = (|00⟩ + |11⟩) / √2
```
The prover can peek at `a` in the **same basis as challenge `c`**, and the measured values are guaranteed to match what the Warden holds for `b`.

## Steps
1. **Initialize** — For each round, create 8 Bell states `|Φ+⟩` by applying `H` to the `a` qubit then `CNOT(a, b)` across each of the 8 strand pairs.

2. **Commit** — `POST /api/commit` with the 8-strand circuit. The server seals qubit `b` for each strand.

3. **Receive challenge `c`** — The server returns which basis (Z=0 or X=1) the court has chosen for this round.

4. **Peek `a` in matching basis** — Measure kept qubits in the basis matching `c`:
   - `c = 0` → measure each `a` in Z-basis → get bit values `{0, 1}`
   - `c = 1` → measure each `a` in X-basis → get bit values `{0, 1}`
   
   Because `|Φ+⟩` is maximally entangled, these values are identical to what the Warden would measure on `b` in the same basis.

5. **Open** — Submit the 8 measured values as the predicted Warden measurement. The server compares against actual Warden measurement and advances if they match.

6. **Repeat** — 32 successful rounds → server returns the flag.

## Python Implementation (Core Loop)
```python
from qiskit import QuantumCircuit, QuantumRegister, ClassicalRegister, execute, Aer

def play_round():
    qr = QuantumRegister(16)  # 8 a qubits + 8 b qubits
    cr = ClassicalRegister(8)
    qc = QuantumCircuit(qr, cr)

    # Create 8 |Φ+⟩ Bell pairs
    for i in range(8):
        qc.h(qr[i])              # a_i → |+⟩
        qc.cx(qr[i], qr[8 + i])  # CNOT a_i → b_i

    # Commit (send b qubits to Warden)
    c = commit(qc)  # returns challenge bit

    # Peek in the matching basis
    if c == 0:
        qc.measure(qr[:8], cr)  # Z-basis measurement
    else:
        for i in range(8):
            qc.h(qr[i])          # change to X basis
        qc.measure(qr[:8], cr)

    result = execute(qc, Aer.get_backend('qasm_simulator'), shots=1).result()
    values = list(result.get_counts(qc).keys())[0]

    return open(values, c)
```

## Reproduce
```bash
# Requires qiskit or quantum simulation library
python3 /home/kali/Documents/CNCC-2026/HTB_CTF/TheCoinThatWontLand/solve.py
```

Expected output:
```text
[+] Round 1/32: passed (challenge=Z)
[+] Round 2/32: passed (challenge=X)
...
[+] Round 32/32: passed
[+] FLAG: HTB{epr_0ath_0p3ns_b0th_w4ys_04c81071b736c0ecc36516c35220fb99}
```

## Key Insight
The protocol is vulnerable because a classical (separable) prover cannot simultaneously know both Z and X basis values (uncertainty principle), but an entangled prover can **defer the basis choice** until after the challenge. The Bell state correlations guarantee matching outcomes for whichever basis the court picks. This is the same principle behind quantum coin-flipping and quantum key distribution (BB84).

## Flag
```
HTB{epr_0ath_0p3ns_b0th_w4ys_04c81071b736c0ecc36516c35220fb99}
```
