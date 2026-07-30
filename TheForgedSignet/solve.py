#!/usr/bin/env python3
"""Solver for The Forged Signet — recover the hidden First Mark s using Simon's algorithm."""

import argparse
import sys

import requests

BASE_URL = "http://154.57.164.71:31847"


def bitstr_to_int(b: str) -> int:
    return int(b, 2)


def int_to_bitstr(x: int, n: int) -> str:
    return format(x, f"0{n}b")


def get_oracle_info(base_url: str) -> dict:
    r = requests.get(f"{base_url}/api/oracle")
    r.raise_for_status()
    return r.json()


def run_oracle(base_url: str, layer: str, shots: int = 256) -> list:
    r = requests.post(
        f"{base_url}/api/run",
        headers={"content-type": "application/json"},
        json={"layer": layer, "shots": shots},
    )
    r.raise_for_status()
    data = r.json()
    if "error" in data:
        raise RuntimeError(f"oracle error: {data['error']}")
    return data["samples"]


def nullspace_gf2(rows: list, n: int) -> list:
    """Return a basis (list of int bitmasks) for the nullspace of the matrix
    whose rows are `rows` over GF(2)."""
    mat = list(rows)
    m = len(mat)
    pivot_cols = []
    r = 0
    for c in range(n):
        pivot = None
        for i in range(r, m):
            if (mat[i] >> c) & 1:
                pivot = i
                break
        if pivot is None:
            continue
        mat[r], mat[pivot] = mat[pivot], mat[r]
        pivot_cols.append(c)
        for i in range(m):
            if i != r and ((mat[i] >> c) & 1):
                mat[i] ^= mat[r]
        r += 1
        if r >= m:
            break

    pivot_set = set(pivot_cols)
    free_cols = [c for c in range(n) if c not in pivot_set]

    basis = []
    for free in free_cols:
        vec = 1 << free
        for pc, row in zip(pivot_cols, mat):
            if (row >> free) & 1:
                vec |= 1 << pc
        basis.append(vec)
    return basis


def enumerate_nullspace(basis: list):
    """Yield every non-zero vector in the span of `basis`."""
    d = len(basis)
    for mask in range(1, 1 << d):
        vec = 0
        for i in range(d):
            if (mask >> i) & 1:
                vec ^= basis[i]
        yield vec


def solve_simon(base_url: str, n: int, target_rank: int = None, max_batches: int = 20) -> list:
    """Collect Simon samples, build the orthogonal system y·s=0, and return a
    basis for the candidate nullspace."""
    target_rank = target_rank or n - 1
    samples = set()
    mat = []
    rank = 0
    batches = 0

    while rank < target_rank and batches < max_batches:
        batch = run_oracle(base_url, "H", 256)
        batches += 1
        for s in batch:
            if s == "0" * n:
                continue
            y = bitstr_to_int(s)
            if y in samples:
                continue
            samples.add(y)
            # incremental Gaussian elimination
            reduced = y
            for row in mat:
                reduced = min(reduced, reduced ^ row)
            if reduced:
                mat.append(reduced)
                rank += 1
                if rank == target_rank:
                    break
        print(f"[+] batches={batches}, unique samples={len(samples)}, rank={rank}")

    if rank < target_rank:
        print(f"[!] rank {rank} < {target_rank}; more samples may be needed")

    return nullspace_gf2(mat, n)


def forge(base_url: str, s: str) -> dict:
    r = requests.post(
        f"{base_url}/api/forge",
        headers={"content-type": "application/json"},
        json={"s": s},
    )
    r.raise_for_status()
    return r.json()


def main():
    parser = argparse.ArgumentParser(description="Recover the First Mark via Simon's algorithm")
    parser.add_argument("--url", default=BASE_URL, help="oracle base URL")
    parser.add_argument("--n", type=int, default=64, help="register size")
    args = parser.parse_args()

    info = get_oracle_info(args.url)
    print("[+] oracle info:", info)
    n = info.get("n", args.n)

    basis = solve_simon(args.url, n)
    dim = len(basis)
    print(f"[+] nullspace dimension: {dim}")

    if dim == 0:
        print("[-] nullspace is trivial; nothing to forge")
        sys.exit(1)

    for cand in enumerate_nullspace(basis):
        s = int_to_bitstr(cand, n)
        print(f"[+] trying candidate s: {s}")
        res = forge(args.url, s)
        if res.get("forged"):
            print(f"[+] FLAG: {res.get('flag')}")
            return
        print(f"[!] forge response: {res}")

    print("[-] no candidate forged the seal")


if __name__ == "__main__":
    main()
