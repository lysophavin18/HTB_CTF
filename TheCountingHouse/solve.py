#!/usr/bin/env python3
"""Solver for The Counting House — forge quantum notes, read sealed bids, and settle."""

import argparse
import hashlib
import sys
import requests
from concurrent.futures import ThreadPoolExecutor, as_completed

BASE_URL = "http://154.57.164.81:31699"


def rank_gf2(rows: list) -> int:
    """Rank of a list of 8-bit integer rows over GF(2)."""
    mat = list(rows)
    rank = 0
    r = 0
    for c in range(8):
        pivot = None
        for i in range(r, len(mat)):
            if (mat[i] >> c) & 1:
                pivot = i
                break
        if pivot is None:
            continue
        mat[r], mat[pivot] = mat[pivot], mat[r]
        for i in range(len(mat)):
            if i != r and ((mat[i] >> c) & 1):
                mat[i] ^= mat[r]
        r += 1
        rank += 1
        if r >= len(mat):
            break
    return rank


def build_Hv(v: int) -> list:
    """Build the 4x8 parity-check matrix H_v for a note value v.
    The server uses the *last* byte of the SHA256 digest, not the first."""
    rows = []
    i = 0
    while len(rows) < 4:
        s = f"eastreach-note-v{v}-{i}"
        row = hashlib.sha256(s.encode()).digest()[-1]
        tmp = rows + [row]
        if rank_gf2(tmp) > len(rows):
            rows.append(row)
        i += 1
    return rows


def kernel_basis(H: list) -> list:
    """Return a basis (list of 8-bit ints) for ker(H) over GF(2)."""
    # H is list of rows. Solve H x = 0.
    # Gaussian elimination on augmented matrix [H | I].
    mat = [row | (1 << (8 + i)) for i, row in enumerate(H)]
    n_rows = len(mat)
    n_cols = 8
    pivot_cols = []
    r = 0
    for c in range(n_cols):
        pivot = None
        for i in range(r, n_rows):
            if (mat[i] >> c) & 1:
                pivot = i
                break
        if pivot is None:
            continue
        mat[r], mat[pivot] = mat[pivot], mat[r]
        pivot_cols.append(c)
        for i in range(n_rows):
            if i != r and ((mat[i] >> c) & 1):
                mat[i] ^= mat[r]
        r += 1
        if r >= n_rows:
            break

    # Free columns correspond to kernel basis.
    pivot_set = set(pivot_cols)
    free_cols = [c for c in range(n_cols) if c not in pivot_set]
    basis = []
    for free in free_cols:
        vec = 1 << free
        for pc, row in zip(pivot_cols, mat):
            if (row >> free) & 1:
                vec |= 1 << pc
        basis.append(vec)
    return basis


def note_circuit(v: int) -> list:
    """Return a circuit that prepares the subspace state |A_v>."""
    H = build_Hv(v)
    basis = kernel_basis(H)
    # Put basis in row-echelon form to identify free/pivot columns.
    mat = list(basis)
    pivot_cols = []
    r = 0
    for c in range(8):
        pivot = None
        for i in range(r, len(mat)):
            if (mat[i] >> c) & 1:
                pivot = i
                break
        if pivot is None:
            continue
        mat[r], mat[pivot] = mat[pivot], mat[r]
        for i in range(len(mat)):
            if i != r and ((mat[i] >> c) & 1):
                mat[i] ^= mat[r]
        pivot_cols.append(c)
        r += 1
        if r >= len(mat):
            break

    pivot_set = set(pivot_cols)
    free_cols = [c for c in range(8) if c not in pivot_set]
    assert len(free_cols) == len(pivot_cols) == 4

    circuit = []
    # Pivot columns hold the logical |+> states.
    for pc in pivot_cols:
        circuit.append(["H", pc])
    # Free columns are parity bits computed from the logical rows.
    for idx, pc in enumerate(pivot_cols):
        for fc in free_cols:
            if (mat[idx] >> fc) & 1:
                circuit.append(["CX", pc, fc])
    return circuit


def new_session(base_url: str) -> dict:
    r = requests.post(f"{base_url}/api/new")
    r.raise_for_status()
    return r.json()


def market_info(base_url: str) -> dict:
    r = requests.get(f"{base_url}/api/market")
    r.raise_for_status()
    return r.json()


def enter(base_url: str, token: str, circuit: list) -> dict:
    r = requests.post(
        f"{base_url}/api/enter",
        headers={"content-type": "application/json"},
        json={"token": token, "circuit": circuit},
    )
    r.raise_for_status()
    return r.json()


def read_book(base_url: str, token: str, bidder: int, position: int, basis: str, shots: int = 1) -> dict:
    r = requests.post(
        f"{base_url}/api/book",
        headers={"content-type": "application/json"},
        json={"token": token, "bidder": bidder, "position": position, "basis": basis, "shots": shots},
    )
    r.raise_for_status()
    return r.json()


def seal_commit(base_url: str, token: str) -> dict:
    # 8 strands, each a Bell state |Phi+>
    bell = [["H", "a"], ["CX", "a", "b"]]
    r = requests.post(
        f"{base_url}/api/seal/commit",
        headers={"content-type": "application/json"},
        json={"token": token, "slots": [bell] * 8},
    )
    r.raise_for_status()
    return r.json()


def seal_peek(base_url: str, token: str, basis: str) -> dict:
    r = requests.post(
        f"{base_url}/api/seal/peek",
        headers={"content-type": "application/json"},
        json={"token": token, "basis": basis},
    )
    r.raise_for_status()
    return r.json()


def seal_open(base_url: str, token: str, values: list) -> dict:
    r = requests.post(
        f"{base_url}/api/seal/open",
        headers={"content-type": "application/json"},
        json={"token": token, "values": values},
    )
    r.raise_for_status()
    return r.json()


def settle(base_url: str, token: str, circuit: list, value: int) -> dict:
    r = requests.post(
        f"{base_url}/api/settle",
        headers={"content-type": "application/json"},
        json={"token": token, "circuit": circuit, "value": value},
    )
    r.raise_for_status()
    return r.json()


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--url", default=BASE_URL)
    args = parser.parse_args()

    info = market_info(args.url)
    print("[+] market info:", info)
    entry_value = info["note"]["entry_value"]
    rivals = info["book"]["rivals"]
    bits = info["book"]["bits"]
    seal_rounds = info["settlement"]["seal_rounds"]

    sess = new_session(args.url)
    print("[+] session:", sess)
    token = sess["token"]

    # 1. Forge entry note
    print(f"[+] forging entry note of value {entry_value}")
    entry_circuit = note_circuit(entry_value)
    print("[+] entry circuit:", entry_circuit)
    res = enter(args.url, token, entry_circuit)
    print("[+] enter response:", res)
    if not res.get("seated"):
        print("[-] failed to take a seat")
        sys.exit(1)

    # 2. Read sealed book
    print("[+] reading sealed book")
    bids = {}
    SHOTS = 8

    def read_one(bidder, pos):
        z = read_book(args.url, token, bidder, pos, "Z", SHOTS)
        x = read_book(args.url, token, bidder, pos, "X", SHOTS)
        return bidder, pos, z.get("outcomes", []), x.get("outcomes", [])

    results = {}
    with ThreadPoolExecutor(max_workers=16) as ex:
        futures = {ex.submit(read_one, b, p): (b, p) for b in range(rivals) for p in range(bits)}
        for fut in as_completed(futures):
            b, p, z_vals, x_vals = fut.result()
            results[(b, p)] = (z_vals, x_vals)

    for bidder in range(rivals):
        bid_bits = []
        for pos in range(bits):
            z_vals, x_vals = results[(bidder, pos)]
            z_set = set(z_vals)
            x_set = set(x_vals)
            if len(z_set) == 1:
                bit = z_vals[0]
            elif len(x_set) == 1:
                bit = x_vals[0]
            else:
                z_maj = max(set(z_vals), key=z_vals.count)
                x_maj = max(set(x_vals), key=x_vals.count)
                z_conf = z_vals.count(z_maj) / len(z_vals)
                x_conf = x_vals.count(x_maj) / len(x_vals)
                bit = z_maj if z_conf >= x_conf else x_maj
                if z_conf < 0.8 and x_conf < 0.8:
                    print(f"[!] ambiguous at bidder={bidder} pos={pos}: Z={z_vals} X={x_vals}; guessing {bit}")
            bid_bits.append(bit)
        bid_val = int("".join(str(b) for b in bid_bits), 2)
        bids[bidder] = bid_val
        print(f"[+] bidder {bidder}: {bid_bits} = {bid_val}")

    clearing_price = max(bids.values())
    print(f"[+] clearing price (max bid): {clearing_price}")

    # 3. Pass seal check
    print("[+] passing seal check")
    for rnd in range(seal_rounds):
        commit_res = seal_commit(args.url, token)
        c = commit_res.get("challenge", commit_res.get("c", 0))
        basis = "Z" if c == 0 else "X"
        peek_res = seal_peek(args.url, token, basis)
        values = peek_res.get("a_outcomes", peek_res.get("values", []))
        open_res = seal_open(args.url, token, values)
        print(f"[+] seal round {rnd+1}: challenge={c}, held={open_res.get('held')}")
        if not open_res.get("held"):
            print("[-] seal broken")
            sys.exit(1)
        if open_res.get("rounds_done", 0) >= open_res.get("total", seal_rounds):
            print("[+] seal check complete")
            break
        if "flag" in open_res:
            print(f"[+] early flag: {open_res['flag']}")
            return

    # 4. Forge settlement note
    print(f"[+] forging settlement note of value {clearing_price}")
    settle_circuit = note_circuit(clearing_price)
    res = settle(args.url, token, settle_circuit, clearing_price)
    print("[+] settle response:", res)
    if res.get("deed"):
        print(f"[+] FLAG: {res.get('deed')}")
    else:
        print("[-] settlement failed")


if __name__ == "__main__":
    main()
