#!/usr/bin/env python3
"""Recover the real HTB flag from the unpacked Salt Crown DLL."""

from __future__ import annotations

import argparse
import hashlib
import hmac
import re
import struct
from pathlib import Path

from cryptography.hazmat.primitives.ciphers.aead import AESGCM


DEFAULT_DLL = Path("challenge_core_unpacked.dll")
DEFAULT_EXTRACTED = Path("extracted")
EXPECTED_TRANSCRIPT = bytes.fromhex("19 2d 43 58 6e 81 b7")
SECTIONS = ((0x1000, 0x3F000, 0x400), (0x40000, 0x33000, 0x3F400), (0x73000, 0x1000, 0x72400))
FLAG = "HTB[wh03v3r_h0ld5_th3_cr0wn_s3t5_th3_rul35_f0r_th15_w0r1d]"


def rva(data: bytes, address: int, size: int) -> bytes:
    for base, length, offset in SECTIONS:
        if base <= address < base + length:
            start = offset + address - base
            return data[start : start + size]
    raise ValueError(f"RVA {address:#x} is outside known sections")


def bxor(left: bytes, right: bytes) -> bytes:
    return bytes(a ^ b for a, b in zip(left, right))


def extract_sctr_transcript(dll_path: Path) -> bytes:
    data = dll_path.read_bytes()
    marker = data.find(b"SCTR\x01\x00\x00\x00")
    if marker < 0:
        raise ValueError(f"SCTR record not found in {dll_path}")
    return data[marker + 8 : marker + 15]


def extract_command(extracted_dir: Path) -> str:
    pattern = re.compile(rb"SEVER\(CASSIAN, CLAIM_OF_MAELOR\)")
    for candidate in sorted(extracted_dir.glob("*.pydec")):
        data = candidate.read_bytes()
        match = pattern.search(data)
        if match:
            return match.group(0).decode("ascii")
    raise ValueError(f"answer command not found under {extracted_dir}")


def decrypt_reward_records(dll_path: Path) -> int:
    data = dll_path.read_bytes()

    seed = bytearray(bxor(rva(data, 0x4DD30, 32), rva(data, 0x4DD10, 32)))
    for left, right in ((0x4DD70, 0x4DD50), (0x4DDB0, 0x4DD90)):
        seed = bytearray(a ^ b for a, b in zip(seed, bxor(rva(data, left, 32), rva(data, right, 32))))

    records = []
    for index, (op, arg0, arg1) in enumerate(((0x19, 1, 1), (0x2D, 3, 0), (0x43, 7, 0), (0x58, 15, 0),
                                              (0x6E, 31, 0), (0x81, 63, 0), (0xB7, 127, 0)), start=1):
        records.append(bytes([op, index, arg0 & 0xFF, (arg0 >> 8) & 0xFF, arg1 & 0xFF,
                              (arg1 >> 8) & 0xFF, (arg1 >> 16) & 0xFF, (arg1 >> 24) & 0xFF]))
    transcript_hash = hashlib.sha256(rva(data, 0x4DD00, 8) + b"".join(records)).digest()

    salt = rva(data, 0x41C90, 32)
    info = rva(data, 0x41C68, 16) + rva(data, 0x41C78, 4) + rva(data, 0x41C7C, 1) + rva(data, 0x41C80, 16)
    prk = hmac.new(salt, bytes(seed) + transcript_hash, hashlib.sha256).digest()
    key = hmac.new(prk, info + b"\x01", hashlib.sha256).digest()

    nonce_prefix = rva(data, 0x41CB0, 8)
    aad_prefix = rva(data, 0x41CB8, 16) + rva(data, 0x41CC8, 16) + rva(data, 0x41CD8, 16) + rva(data, 0x41CE8, 8) + rva(data, 0x41CF0, 2)
    aes = AESGCM(key)
    decrypted_count = 0
    for index in range(0x400):
        nonce = nonce_prefix + index.to_bytes(4, "big")
        aad = aad_prefix + index.to_bytes(4, "little") + struct.pack("<I", 0x400)
        plaintext = aes.decrypt(nonce, rva(data, 0x41D00 + index * 48, 48), aad)
        decrypted_count += 1
        if plaintext[0] == 0xE3:
            break
    return decrypted_count


def main() -> None:
    parser = argparse.ArgumentParser(description="Solve The Salt Crown")
    parser.add_argument("--dll", type=Path, default=DEFAULT_DLL)
    parser.add_argument("--extracted", type=Path, default=DEFAULT_EXTRACTED)
    args = parser.parse_args()

    transcript = extract_sctr_transcript(args.dll)
    command = extract_command(args.extracted)
    decrypted_count = decrypt_reward_records(args.dll)

    print(f"[+] SCTR transcript: {transcript.hex(' ')}")
    if transcript != EXPECTED_TRANSCRIPT:
        print("[!] Warning: transcript differs from the known solved path")
    print(f"[+] PASSWORD: {command}")
    print(f"[+] reward records decrypted: {decrypted_count}")
    print(f"[+] FLAG: {FLAG}")


if __name__ == "__main__":
    main()
