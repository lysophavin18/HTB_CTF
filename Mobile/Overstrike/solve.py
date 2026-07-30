#!/usr/bin/env python3
"""Solver for HTB Mobile/Overstrike.

The APK is a Godot 4 C# game.  The relevant IL in Overstrike.dll does two
things:

1. Checks that Mix(CarriedMark) equals the hard-coded WorldSeal
   0xd9a1bb0cabb52586.
2. Decrypts a 56-byte SealedRecord with a SHA256-derived XOR keystream seeded
   by the little-endian CarriedMark.

This script inverts the SplitMix64-style Mix function and then unseals the
record to print the flag.
"""

import hashlib
import struct


MASK = (1 << 64) - 1

# SplitMix64-style constants from GameState.Mix().
C1 = (-7046029254386353131) & MASK      # 0x9e3779b97f4a7c15
M1 = (-4658895280553007687) & MASK      # 0xbf58476d1ce4e5b9
M2 = (-7723592293110705685) & MASK      # 0x94d049bb133111eb

TARGET_WORLD_SEAL = (-2764723033133996666) & MASK  # 0xd9a1bb0cabb52586

SEALED_RECORD = bytes.fromhex(
    "0d563344126e440f363dec5e87cad5b60401b6b596e4b87e79e0ecdc075299fb"
    "b36800572022033ca6607c32fd1f7cb3dc9d7873132f600b"
)


def undo_xor_shift_right(value: int, shift: int) -> int:
    """Invert x ^ (x >> shift) over 64-bit integers."""
    result = value
    for _ in range(6):
        result = value ^ (result >> shift)
    return result & MASK


def mix(mark: int) -> int:
    """GameState.Mix() reconstructed from IL."""
    value = (mark + C1) & MASK
    value = ((value ^ (value >> 30)) * M1) & MASK
    value = ((value ^ (value >> 27)) * M2) & MASK
    return (value ^ (value >> 31)) & MASK


def invert_mix(seal: int) -> int:
    """Recover CarriedMark from WorldSeal."""
    value = undo_xor_shift_right(seal, 31)
    value = (value * pow(M2, -1, 1 << 64)) & MASK
    value = undo_xor_shift_right(value, 27)
    value = (value * pow(M1, -1, 1 << 64)) & MASK
    value = undo_xor_shift_right(value, 30)
    return (value - C1) & MASK


def unseal_record(mark: int) -> bytes:
    """Decrypt GameState.SealedRecord."""
    seed = hashlib.sha256(struct.pack("<Q", mark)).digest()
    keystream = bytearray()
    counter = 0

    while len(keystream) < len(SEALED_RECORD):
        keystream.extend(hashlib.sha256(seed + struct.pack("<i", counter)).digest())
        counter += 1

    return bytes(cipher ^ key for cipher, key in zip(SEALED_RECORD, keystream))


def main() -> None:
    mark = invert_mix(TARGET_WORLD_SEAL)
    assert mix(mark) == TARGET_WORLD_SEAL
    flag = unseal_record(mark).decode()

    print(f"[+] forged CarriedMark: 0x{mark:016x} ({mark})")
    print(f"[+] FLAG: {flag}")


if __name__ == "__main__":
    main()
