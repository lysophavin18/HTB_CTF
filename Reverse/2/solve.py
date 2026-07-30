#!/usr/bin/env python3
import argparse
import hashlib
import os
import struct
import subprocess
import sys

import numpy as np
from scipy.optimize import least_squares


SECTION_DATA_VADDR = 0x5000
SECTION_DATA_OFFSET = 0x5000

SYMBOLS = {
    "VOW_LEN": (0x5020, 4),
    "VOW_CIPHER": (0x5030, 30),
    "ECHO_S": (0x5060, 64),
    "L2_B": (0x50A0, 32),
    "L1_B": (0x50C0, 32),
    "L0_B": (0x50E0, 32),
    "L2_W": (0x5100, 64),
    "L1_W": (0x5140, 64),
    "L0_W": (0x5180, 64),
}


def read_symbol(blob, name):
    addr, size = SYMBOLS[name]
    start = SECTION_DATA_OFFSET + (addr - SECTION_DATA_VADDR)
    return blob[start:start + size]


def signed_bytes(raw):
    return np.array([b if b < 128 else b - 256 for b in raw], dtype=np.int64)


def load_model(path):
    blob = open(path, "rb").read()

    model = {
        "l0_w": signed_bytes(read_symbol(blob, "L0_W")).reshape(8, 8),
        "l1_w": signed_bytes(read_symbol(blob, "L1_W")).reshape(8, 8),
        "l2_w": signed_bytes(read_symbol(blob, "L2_W")).reshape(8, 8),
        "l0_b": np.array(struct.unpack("<8i", read_symbol(blob, "L0_B")), dtype=np.int64),
        "l1_b": np.array(struct.unpack("<8i", read_symbol(blob, "L1_B")), dtype=np.int64),
        "l2_b": np.array(struct.unpack("<8i", read_symbol(blob, "L2_B")), dtype=np.int64),
        "echo": np.array(struct.unpack("<8q", read_symbol(blob, "ECHO_S")), dtype=np.int64),
        "vow_len": struct.unpack("<I", read_symbol(blob, "VOW_LEN"))[0],
        "cipher": read_symbol(blob, "VOW_CIPHER"),
    }
    model["cipher"] = model["cipher"][:model["vow_len"]]
    return model


def leaky(values):
    return np.where(values < 0, 2 * values, values)


def forward(model, x):
    x = np.array(x, dtype=np.int64)
    h0 = leaky(model["l0_w"].dot(x) + model["l0_b"])
    h1 = leaky(model["l1_w"].dot(h0) + model["l1_b"])
    return model["l2_w"].dot(h1) + model["l2_b"]


def solve_tones(model):
    target = model["echo"].astype(float)

    def residual(x):
        return (forward(model, x).astype(float) - target) / 1_000_000.0

    starts = [
        np.full(8, 64.0),
        np.full(8, 96.0),
        np.full(8, 128.0),
        np.array([83, 97, 108, 116, 67, 114, 119, 110], dtype=float),
    ]

    best = None
    rng = np.random.default_rng(0xA57A)
    for start in starts + [rng.uniform(0, 255, 8) for _ in range(64)]:
        result = least_squares(
            residual,
            start,
            bounds=(-10000, 10000),
            max_nfev=20000,
            xtol=1e-12,
            ftol=1e-12,
            gtol=1e-12,
        )
        candidate = np.rint(result.x).astype(np.int64)
        diff = forward(model, candidate) - model["echo"]
        score = int(np.abs(diff).sum())
        if best is None or score < best[0]:
            best = (score, candidate, diff)
        if score == 0:
            return candidate

    raise RuntimeError(f"no exact solution found; best score={best[0]}, tones={best[1].tolist()}, diff={best[2].tolist()}")


def decrypt_flag(model, tones):
    # The success path casts the eight parsed ints to bytes, appends a 32-bit
    # block counter. VOW_LEN is 30, so only counter block 0 is used.
    key = hashlib.sha256(bytes(int(t) & 0xFF for t in tones) + b"\x00\x00\x00\x00").digest()
    return bytes(c ^ k for c, k in zip(model["cipher"], key)).decode()


def main():
    parser = argparse.ArgumentParser(description="Solve Ringtrue")
    parser.add_argument("binary", nargs="?", default=os.path.join(os.path.dirname(__file__), "ringtrue"))
    parser.add_argument("--run", action="store_true", help="also run the target binary with the recovered tones")
    args = parser.parse_args()

    model = load_model(args.binary)
    tones = solve_tones(model)
    voice = bytes(int(t) & 0xFF for t in tones).decode("latin-1")
    flag = decrypt_flag(model, tones)

    print(f"[+] tones: {' '.join(map(str, tones.tolist()))}")
    print(f"[+] voice: {voice}")
    print(f"[+] FLAG: {flag}")

    if args.run:
        proc = subprocess.run(
            [args.binary],
            input=" ".join(map(str, tones.tolist())) + "\n",
            text=True,
            capture_output=True,
            check=False,
        )
        print(proc.stdout)


if __name__ == "__main__":
    main()
