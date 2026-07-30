#!/usr/bin/env python3
"""
Solver for First Mark.

The ELF is RV32I + Zmmul and uses four custom RISC-V instructions in the
custom opcode space.  The validator loops over 16 bytes:

    a0 = input[i]
    a0 = rune1(a0, rot_table[i] & 7)       # rotate right over one byte
    a0 = rune2(a0, mul_table[i])           # GF(2^8) multiply, AES polynomial
    a0 = rune3(a0, state)                  # hinted xor/carry state
    state = a0
    rune4(a0, expected_table[i])           # compare/attest side effect

The third rune was given by the vault note:
    out = a0 ^ state ^ carry
    carry = old_a0 & state
with carry initially 0 and state initially 0xA5.

To recover the mark, invert rune3 from the expected table, then brute the
single input byte that satisfies rune2(rune1(byte)) for each position.
"""

from __future__ import annotations

import argparse
from pathlib import Path


TEXT_VADDR = 0x20000000
RODATA_VADDR = 0x20000178
RODATA_FILE_OFFSET = 0x1178
RODATA_SIZE = 0xBC

ROT_TABLE_ADDR = 0x200001F4
MUL_TABLE_ADDR = 0x20000204
EXPECTED_ADDR = 0x20000214

FLAG_PREFIX = "MPTC"


def gf256_mul(a: int, b: int, poly: int = 0x1B) -> int:
    """AES-style GF(2^8) multiply using reduction polynomial 0x11B."""
    result = 0
    a &= 0xFF
    b &= 0xFF
    for _ in range(8):
        if b & 1:
            result ^= a
        carry = a & 0x80
        a = (a << 1) & 0xFF
        if carry:
            a ^= poly
        b >>= 1
    return result & 0xFF


def ror8(value: int, count: int) -> int:
    count &= 7
    value &= 0xFF
    return ((value >> count) | (value << (8 - count))) & 0xFF if count else value


def extract_table(blob: bytes, addr: int, size: int = 16) -> list[int]:
    offset = RODATA_FILE_OFFSET + (addr - RODATA_VADDR)
    return list(blob[offset:offset + size])


def recover_mark(blob: bytes) -> str:
    rot_table = extract_table(blob, ROT_TABLE_ADDR)
    mul_table = extract_table(blob, MUL_TABLE_ADDR)
    expected = extract_table(blob, EXPECTED_ADDR)

    # Invert rune3 from the compare table.
    state = 0xA5
    carry = 0
    pre_rune3 = []
    for out in expected:
        old_a0 = out ^ state ^ carry
        pre_rune3.append(old_a0)
        carry = old_a0 & state
        state = out

    # Invert rune1+rune2 by trying each byte.  The domain is tiny and avoids
    # needing a separate multiplicative inverse for every GF constant.
    recovered = []
    for index, wanted in enumerate(pre_rune3):
        matches = [
            candidate
            for candidate in range(256)
            if gf256_mul(ror8(candidate, rot_table[index] & 7), mul_table[index]) == wanted
        ]
        if len(matches) != 1:
            raise ValueError(f"position {index}: expected one byte, got {matches!r}")
        recovered.append(matches[0])

    return bytes(recovered).decode("ascii")


def main() -> None:
    parser = argparse.ArgumentParser(description="Recover the First Mark from first-mark.elf")
    parser.add_argument("elf", nargs="?", default="first-mark.elf", help="path to first-mark.elf")
    parser.add_argument("--prefix", default=FLAG_PREFIX, help="flag wrapper prefix, default: MPTC")
    args = parser.parse_args()

    blob = Path(args.elf).read_bytes()
    mark = recover_mark(blob)
    print(f"[+] First Mark: {mark}")
    print(f"[+] FLAG: {args.prefix}{{{mark}}}")


if __name__ == "__main__":
    main()
