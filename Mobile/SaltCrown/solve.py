#!/usr/bin/env python3
from itertools import combinations_with_replacement
from pathlib import Path

MASK = 0xFFFFFFFF
FNV_OFFSET = 0x811C9DC5
FNV_PRIME = 0x01000193
MIX1 = 0x85EBCA77
MIX2 = 0xC2B2AE3D
GOLDEN = 0x9E3779B9
SEALED = bytes.fromhex("75c9ab6b9a53cfbf1fe97e4a939425e029cf87a9c280dedc")


def rol32(x, r):
    return ((x << r) & MASK) | (x >> (32 - r))


def admit_bucket(rubbing: bytes, choke: int) -> int:
    """Python port of native AshVault.admit_bucket from libashvault."""
    if not rubbing:
        return -1

    # Build 64-word wear lattice from the rubbing.
    lattice = []
    even_len = len(rubbing) - (len(rubbing) & 1)
    for salt in range(64):
        h = FNV_OFFSET
        i = 0
        while i < even_len:
            h = ((((rubbing[i] + salt) & MASK) ^ h) * FNV_PRIME) & MASK
            t = (((rubbing[i + 1] + salt) & MASK) ^ h) & MASK
            h = ((h >> 11) ^ t) & MASK
            h = (h * FNV_PRIME) & MASK
            h = (h ^ (h >> 11)) & MASK
            i += 2
        if i < len(rubbing):
            h = ((((rubbing[i] + salt) & MASK) ^ h) * FNV_PRIME) & MASK
            h = (h ^ (h >> 11)) & MASK
        lattice.append(h)

    # 0x1000 diffusion rounds.
    for rnd in range(0x1000):
        add = (rnd * GOLDEN) & MASK
        out = []
        for i, c in enumerate(lattice):
            x = (rol32(lattice[(i - 1) & 63], 7) ^ rol32(lattice[(i + 1) & 63], 27) ^ c) & MASK
            x = (x * MIX1 + add + i) & MASK
            x ^= x >> 15
            x = (x * MIX2) & MASK
            x ^= rol32(c, 13)
            x ^= x >> 16
            out.append(x & MASK)
        lattice = out

    # Note the native code rotates index (23*choke+41), then XORs index (7*choke+3).
    ecx = (rol32(lattice[(23 * choke + 41) & 63], 11) ^ lattice[(7 * choke + 3) & 63]) & MASK
    return ((ecx >> 13) ^ (ecx >> 5)) & 0xFF


def mix(h: int, v: int) -> int:
    h = (h ^ v) & MASK
    h = (h * FNV_PRIME) & MASK
    h ^= h >> 15
    h = (h * MIX1) & MASK
    h ^= h >> 13
    return h & MASK


def unseal(seed: int) -> str:
    out = []
    h = seed
    for i, b in enumerate(SEALED):
        h = mix(h, i)
        out.append(b ^ ((h >> 24) & 0xFF))
    return "HTB{" + bytes(out).decode("ascii") + "}"


def main():
    rubbing_path = Path("extracted/assets/rubbings/ashvault.dat")
    if not rubbing_path.exists():
        rubbing_path = Path("assets/rubbings/ashvault.dat")
    rubbing = rubbing_path.read_bytes()

    buckets = [admit_bucket(rubbing, i) for i in range(8)]
    print(f"[+] phase buckets: {buckets}")

    for count in range(1, 10):
        for combo in combinations_with_replacement(range(8), count):
            seed = FNV_OFFSET
            for choke in combo:
                seed = mix(seed, choke)
                seed = mix(seed, buckets[choke])
            try:
                flag = unseal(seed)
            except UnicodeDecodeError:
                continue
            inner = flag[4:-1]
            if all(32 <= ord(c) < 127 for c in inner):
                print(f"[+] biting chokes: {combo}")
                print(f"[+] measured seed: 0x{seed:08x}")
                print(f"[+] FLAG: {flag}")
                return
    raise SystemExit("[-] no printable flag candidate found")


if __name__ == "__main__":
    main()
