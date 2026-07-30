#!/usr/bin/env sage
import sys
import base64


ALPHABET = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/"


def log(msg):
    print(msg, flush=True)


def long_to_bytes(n):
    n = int(n)
    if n == 0:
        return b"\x00"
    return n.to_bytes((n.bit_length() + 7) // 8, "big")


def read_body(path):
    body = ""
    for line in open(path, "r", errors="ignore"):
        line = line.strip()
        if line.startswith("-----"):
            continue
        body += line
    return body


def recover_n_candidates(body):
    # First 356 b64 chars decode cleanly to 267 DER bytes.
    der = base64.b64decode(body[:356])

    # PKCS#1 RSA key:
    # 30 82 ... 02 01 00 02 82 01 01 00 <256-byte n>
    n_prefix = der[12:]  # 255 bytes of n

    # body[356] gives top 6 bits of final n byte.
    top6 = ALPHABET.index(body[356])

    out = []
    for low2 in range(4):
        final_byte = (top6 << 2) | low2
        n = int.from_bytes(n_prefix + bytes([final_byte]), "big")
        out.append(Integer(n))

    log(f"[*] Built {len(out)} modulus candidates")
    return out


def recover_q_base(body):
    # Known suffix begins with:
    # 2msCgYEAwLGx...
    # Decoded bytes:
    # da 6b 02 81 81 00 c0 b1 b1 ...
    # da6b = low bytes of p
    # 02 81 81 00 = DER INTEGER header for q
    # then high bytes of q.
    marker = "2msCgYEAwLGx"
    start = body.index(marker)

    # Use the visible valid base64 run only.
    frag = ""
    for ch in body[start:]:
        if ch in ALPHABET:
            frag += ch
        else:
            break

    log(f"[*] q fragment b64 length: {len(frag)}")

    known = base64.b64decode(frag[:104])
    q_high = known[6:]  # remove da6b + ASN.1 q header

    a = ALPHABET.index(frag[104])
    b = ALPHABET.index(frag[105])

    next_byte = (a << 2) | (b >> 4)
    next_high_nibble = b & 0x0F

    known_prefix = int.from_bytes(q_high + bytes([next_byte]), "big")
    known_prefix = (known_prefix << 4) | next_high_nibble

    unknown_bits = 436
    q_base = Integer(known_prefix) << unknown_bits

    log(f"[*] Known q prefix bits: {known_prefix.bit_length()}")
    log(f"[*] Unknown q bits: {unknown_bits}")

    return q_base, unknown_bits


def try_coppersmith(n, q_base, unknown_bits):
    PR = PolynomialRing(Zmod(n), "x")
    x = PR.gen()

    f = (q_base + x).monic()
    X = Integer(2) ** unknown_bits

    log(f"[*] Starting small_roots for n low byte {hex(int(n) & 0xff)}")
    roots = f.small_roots(X=X, beta=0.49, epsilon=0.05)
    log(f"[*] small_roots returned {len(roots)} roots")

    for r in roots:
        q = Integer(q_base + Integer(r))
        if q > 1 and n % q == 0:
            return n // q, q

    return None, None


def decrypt(c, p, q):
    n = p * q
    e = Integer(65537)
    phi = (p - 1) * (q - 1)
    d = inverse_mod(e, phi)
    m = power_mod(c, d, n)
    return long_to_bytes(m)


def main():
    if len(sys.argv) != 3:
        print(f"Usage: sage {sys.argv[0]} fractured_seal.pem flag.enc")
        sys.exit(1)

    log("[*] Reading files")
    body = read_body(sys.argv[1])
    c = Integer(int.from_bytes(open(sys.argv[2], "rb").read(), "big"))

    log("[*] Recovering visible fragments")
    n_candidates = recover_n_candidates(body)
    q_base, unknown_bits = recover_q_base(body)

    for i, n in enumerate(n_candidates):
        log(f"[*] Candidate {i + 1}/4")
        p, q = try_coppersmith(n, q_base, unknown_bits)

        if p is None:
            log("[*] No factor for this candidate")
            continue

        log("[+] Factorization recovered")
        flag = decrypt(c, p, q)

        try:
            flag = flag.decode()
        except Exception:
            flag = repr(flag)

        log(f"[+] FLAG: {flag}")
        return

    log("[-] Failed")


if __name__ == "__main__":
    main()