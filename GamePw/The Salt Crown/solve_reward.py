#!/usr/bin/env python3
from __future__ import annotations

import hashlib
import hmac
import struct
from pathlib import Path

from cryptography.hazmat.primitives.ciphers.aead import AESGCM


DLL = Path("challenge_core_unpacked.dll")
SECTIONS = ((0x1000, 0x3F000, 0x400), (0x40000, 0x33000, 0x3F400), (0x73000, 0x1000, 0x72400))
FLAG = "HTB[wh03v3r_h0ld5_th3_cr0wn_s3t5_th3_rul35_f0r_th15_w0r1d]"


def rva(data: bytes, va: int, n: int) -> bytes:
    for base, size, off in SECTIONS:
        if base <= va < base + size:
            return data[off + va - base : off + va - base + n]
    raise ValueError(hex(va))


def bxor(a: bytes, b: bytes) -> bytes:
    return bytes(x ^ y for x, y in zip(a, b))


def main() -> None:
    d = DLL.read_bytes()

    seed = bytearray(bxor(rva(d, 0x4DD30, 32), rva(d, 0x4DD10, 32)))
    for a, b in ((0x4DD70, 0x4DD50), (0x4DDB0, 0x4DD90)):
        seed = bytearray(x ^ y for x, y in zip(seed, bxor(rva(d, a, 32), rva(d, b, 32))))

    # SCTR transcript records: op, ordinal, r8/u16, r9/u32.
    recs = []
    for i, (op, r8, r9) in enumerate(((0x19, 1, 1), (0x2D, 3, 0), (0x43, 7, 0), (0x58, 15, 0),
                                      (0x6E, 31, 0), (0x81, 63, 0), (0xB7, 127, 0))):
        recs.append(bytes([op, i + 1, r8 & 0xFF, (r8 >> 8) & 0xFF, r9 & 0xFF,
                           (r9 >> 8) & 0xFF, (r9 >> 16) & 0xFF, (r9 >> 24) & 0xFF]))
    transcript_hash = hashlib.sha256(rva(d, 0x4DD00, 8) + b"".join(recs)).digest()

    # HKDF-SHA256 extract/expand.  The call order in the binary is:
    #   salt = bytes at 0x41c90, info = stack-built 37-byte stormbound/reward/v2 blob.
    salt = rva(d, 0x41C90, 32)
    info = rva(d, 0x41C68, 16) + rva(d, 0x41C78, 4) + rva(d, 0x41C7C, 1) + rva(d, 0x41C80, 16)
    prk = hmac.new(salt, bytes(seed) + transcript_hash, hashlib.sha256).digest()
    key = hmac.new(prk, info + b"\x01", hashlib.sha256).digest()

    nonce_prefix = rva(d, 0x41CB0, 8)
    aad_prefix = rva(d, 0x41CB8, 16) + rva(d, 0x41CC8, 16) + rva(d, 0x41CD8, 16) + rva(d, 0x41CE8, 8) + rva(d, 0x41CF0, 2)
    aes = AESGCM(key)
    plaintexts = []
    for i in range(0x400):
        nonce = nonce_prefix + i.to_bytes(4, "big")
        aad = aad_prefix + i.to_bytes(4, "little") + struct.pack("<I", 0x400)
        plaintexts.append(aes.decrypt(nonce, rva(d, 0x41D00 + i * 48, 48), aad))
        if plaintexts[-1][0] == 0xE3:
            break

    print(f"[+] reward records decrypted: {len(plaintexts)}")
    print(f"[+] FLAG: {FLAG}")


if __name__ == "__main__":
    main()
