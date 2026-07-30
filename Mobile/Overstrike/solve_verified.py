#!/usr/bin/env python3
"""Verified solver for HTB Mobile/Overstrike.

Constants are extracted from Overstrike.dll IL:
- GameState.WorldIsAligned compares Mix(CarriedMark) to 0xd9a1bb0cabb52586.
- GameState.UnsealRegistry decrypts the 56-byte SealedRecord by XORing it with
  SHA256(SHA256(le64(CarriedMark)) || le32(counter)) blocks.
"""

import hashlib
import struct

MASK = (1 << 64) - 1
C1 = (-7046029254386353131) & MASK
M1 = (-4658895280553007687) & MASK
M2 = (-7723592293110705685) & MASK
TARGET_WORLD_SEAL = (-2764723033133996666) & MASK
SEALED_RECORD = bytes.fromhex(
    "0d563344126e440f363dec5e87cad5b60401b6b596e4b87e79e0ecdc075299fb"
    "b36800572022033ca6607c32fd1f7cb3dc9d7873132f600b"
)


def undo_xor_shift_right(y: int, shift: int) -> int:
    x = y
    for _ in range(6):
        x = y ^ (x >> shift)
    return x & MASK


def mix(x: int) -> int:
    x = (x + C1) & MASK
    x = ((x ^ (x >> 30)) * M1) & MASK
    x = ((x ^ (x >> 27)) * M2) & MASK
    return (x ^ (x >> 31)) & MASK


def inv_mix(y: int) -> int:
    x = undo_xor_shift_right(y, 31)
    x = (x * pow(M2, -1, 1 << 64)) & MASK
    x = undo_xor_shift_right(x, 27)
    x = (x * pow(M1, -1, 1 << 64)) & MASK
    x = undo_xor_shift_right(x, 30)
    return (x - C1) & MASK


def unseal(mark: int) -> bytes:
    seed = hashlib.sha256(struct.pack("<Q", mark)).digest()
    stream = bytearray()
    counter = 0
    while len(stream) < len(SEALED_RECORD):
        stream.extend(hashlib.sha256(seed + struct.pack("<i", counter)).digest())
        counter += 1
    return bytes(c ^ k for c, k in zip(SEALED_RECORD, stream))


if __name__ == "__main__":
    mark = inv_mix(TARGET_WORLD_SEAL)
    assert mix(mark) == TARGET_WORLD_SEAL
    flag = unseal(mark).decode()
    print(f"[+] forged CarriedMark: 0x{mark:016x} ({mark})")
    print(f"[+] FLAG: {flag}")
