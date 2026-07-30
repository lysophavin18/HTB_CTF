#!/usr/bin/env python3
import argparse
import ast
import hashlib
import re
from pathlib import Path

N = 137

def parse_output(path):
    lines = Path(path).read_text().splitlines()
    if len(lines) < 3:
        raise ValueError("output.txt must contain PK, encrypted_key, and enc_flag")
    pk_line = lines[0].strip()
    if pk_line.startswith("(") and pk_line.endswith(")"):
        pk_line = pk_line[1:-1]
    polys = [p.strip() for p in pk_line.split(",")]
    encrypted_key = ast.literal_eval(lines[1].strip())
    enc_flag = bytes.fromhex(lines[2].strip())
    if len(polys) != N or len(encrypted_key) != N:
        raise ValueError(f"expected {N} polynomials and {N} encrypted bits")
    return polys, encrypted_key, enc_flag

def linearize_polynomials(polys):
    """For boolean inputs over GF(2), x_i^2 = x_i^4 = x_i."""
    A = []
    b = []
    for poly in polys:
        coeff = [0] * N
        const = 0
        if poly != "0":
            for term in poly.split("+"):
                term = term.strip()
                if not term:
                    continue
                if term == "1":
                    const ^= 1
                    continue
                m = re.fullmatch(r"x(\d+)(?:\^[24])?", term)
                if not m:
                    raise ValueError(f"unrecognized term: {term!r}")
                idx = int(m.group(1)) - 1
                if not 0 <= idx < N:
                    raise ValueError(f"variable out of range: {term!r}")
                coeff[idx] ^= 1
        A.append(coeff)
        b.append(const)
    return A, b

def rref_gf2(A, rhs):
    rows = []
    n = len(A[0])
    for coeff, r in zip(A, rhs):
        mask = 0
        for j, c in enumerate(coeff):
            if c:
                mask |= 1 << j
        rows.append([mask, r & 1])

    rank = 0
    pivots = []
    for col in range(n):
        pivot = None
        for rr in range(rank, len(rows)):
            if (rows[rr][0] >> col) & 1:
                pivot = rr
                break
        if pivot is None:
            continue
        rows[rank], rows[pivot] = rows[pivot], rows[rank]
        for rr in range(len(rows)):
            if rr != rank and ((rows[rr][0] >> col) & 1):
                rows[rr][0] ^= rows[rank][0]
                rows[rr][1] ^= rows[rank][1]
        pivots.append(col)
        rank += 1

    # sanity check for inconsistent zero rows
    for mask, r in rows[rank:]:
        if mask == 0 and r:
            raise ValueError("linear system is inconsistent")

    free = [j for j in range(n) if j not in pivots]
    return rows, pivots, free

def all_solutions(rows, pivots, free):
    for value in range(1 << len(free)):
        sol = [0] * N
        for k, col in enumerate(free):
            sol[col] = (value >> k) & 1

        for i, col in enumerate(pivots):
            s = rows[i][1]
            mask = rows[i][0]
            for fcol in free:
                if (mask >> fcol) & 1:
                    s ^= sol[fcol]
            sol[col] = s
        yield sol

def decrypt_ecb(key, ciphertext):
    try:
        from Crypto.Cipher import AES
        return AES.new(key, AES.MODE_ECB).decrypt(ciphertext)
    except ModuleNotFoundError:
        from cryptography.hazmat.primitives.ciphers import Cipher, algorithms, modes
        decryptor = Cipher(algorithms.AES(key), modes.ECB()).decryptor()
        return decryptor.update(ciphertext) + decryptor.finalize()

def unpad_pkcs7(data):
    if not data:
        raise ValueError("empty plaintext")
    pad_len = data[-1]
    if not 1 <= pad_len <= 16:
        raise ValueError("invalid padding")
    if data[-pad_len:] != bytes([pad_len]) * pad_len:
        raise ValueError("invalid padding")
    return data[:-pad_len]

def main():
    ap = argparse.ArgumentParser(description="Solve The Ashen Field")
    ap.add_argument("output", nargs="?", default="output.txt", help="challenge output file")
    args = ap.parse_args()

    polys, encrypted_key, enc_flag = parse_output(args.output)
    A, b = linearize_polynomials(polys)

    # y = A*x + b over GF(2)
    rhs = [y ^ c for y, c in zip(encrypted_key, b)]
    rows, pivots, free = rref_gf2(A, rhs)
    print(f"[*] rank: {len(pivots)}")
    print(f"[*] free variables: {free}")

    for sol in all_solutions(rows, pivots, free):
        # Sage Integer.bits() is little-endian, so msg[0] is the least significant bit.
        key_int = sum(bit << i for i, bit in enumerate(sol))
        aes_key = hashlib.sha256(str(key_int).encode()).digest()
        plaintext = decrypt_ecb(aes_key, enc_flag)
        try:
            flag = unpad_pkcs7(plaintext)
        except ValueError:
            continue

        print(f"[+] KEY: {key_int}")
        print(f"[+] FLAG: {flag.decode(errors='replace')}")
        return

    raise SystemExit("[-] no valid padding/plaintext candidate found")

if __name__ == "__main__":
    main()
