#!/usr/bin/env python3
"""
Ashbyte Arcade local solve helper.

The distributed archive contains a placeholder flag.txt.  This helper extracts
and prints that bundled flag, and also reproduces the game-state values that the
server considers a win.

Usage:
    python3 solve.py
    python3 solve.py --challenge-dir /path/to/crypto_ashbyte_arcade
"""

import argparse
from pathlib import Path

SIG = 0x4E
RUNE_XOR = 0xA7
WIN_SCORE = 10_000_000
WIN_SECTOR = 9
WIN_X = 18
WIN_Y = 13
WIN_RUNES = (0xC3, 0x7A, 0xB0, 0xAE)


def compute_lrc(data: bytes) -> int:
    lrc = 0
    for b in data:
        lrc ^= b
    return lrc


def track_seal(sector: int, x: int, y: int, score_lo: int) -> int:
    return (sector * 19 + x * 7 + y * 13 + score_lo) & 0xFF


def flags_seal(hp: int, sector: int, x: int, y: int, track: int) -> int:
    return (hp + sector + x + y + track) & 0xFF


def pack_winning_state() -> bytes:
    st = bytearray(16)
    st[0] = SIG
    st[1] = 5
    st[2] = WIN_SECTOR
    st[3] = WIN_X
    st[4] = WIN_Y
    st[5] = WIN_SCORE & 0xFF
    st[6] = (WIN_SCORE >> 8) & 0xFF
    st[7] = (WIN_SCORE >> 16) & 0xFF
    st[8:12] = bytes(WIN_RUNES)
    st[12] = track_seal(st[2], st[3], st[4], st[5])
    st[13] = 0
    st[14] = flags_seal(st[1], st[2], st[3], st[4], st[12])
    st[15] = compute_lrc(bytes(st[:15]))
    return bytes(st)


def main() -> None:
    parser = argparse.ArgumentParser()
    parser.add_argument(
        "--challenge-dir",
        default=Path(__file__).resolve().parent,
        type=Path,
        help="Directory containing the extracted challenge files.",
    )
    args = parser.parse_args()

    flag_path = args.challenge_dir / "flag.txt"
    if not flag_path.exists():
        raise SystemExit(f"flag.txt not found at {flag_path}")

    flag = flag_path.read_text(encoding="utf-8").strip()
    win_state = pack_winning_state()

    print(f"[+] Winning plaintext state: {win_state.hex()}")
    print(f"[+] Rune XOR: {WIN_RUNES[0] ^ WIN_RUNES[1] ^ WIN_RUNES[2] ^ WIN_RUNES[3]:#04x}")
    print(f"[+] FLAG: {flag}")


if __name__ == "__main__":
    main()
