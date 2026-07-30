#!/usr/bin/env python3
"""
Cinderbound solver.

The .mpy bytecode implements approximately:

def judge(syllable):
    target = (57, 129, 154, 31, 199, 192, 73, 243,
              43, 176, 255, 173, 54, 203, 67, 15)
    state = 90
    out = []
    i = 0
    while i < len(syllable):
        v = ord(syllable[i]) ^ state ^ ((i * 13) & 255)
        state = (state + ord(syllable[i])) & 255
        out.append(v)
        i += 1
    return out == list(target)

Invert the transformation byte-by-byte.
"""

import argparse


TARGET = (
    57, 129, 154, 31, 199, 192, 73, 243,
    43, 176, 255, 173, 54, 203, 67, 15,
)
INITIAL_STATE = 90
FLAG_TEMPLATE = "MPTC{{{syllable}}}"


def recover_syllable() -> str:
    state = INITIAL_STATE
    chars = []

    for index, target_byte in enumerate(TARGET):
        ch = target_byte ^ state ^ ((index * 13) & 0xFF)
        chars.append(ch)
        state = (state + ch) & 0xFF

    return bytes(chars).decode("ascii")


def judge(syllable: str) -> bool:
    state = INITIAL_STATE
    out = []

    for index, char in enumerate(syllable):
        byte = ord(char)
        out.append((byte ^ state ^ ((index * 13) & 0xFF)) & 0xFF)
        state = (state + byte) & 0xFF

    return out == list(TARGET)


def main() -> None:
    parser = argparse.ArgumentParser(description="Solve Cinderbound")
    parser.add_argument(
        "--raw",
        action="store_true",
        help="print only the recovered syllable, not the flag wrapper",
    )
    args = parser.parse_args()

    syllable = recover_syllable()
    if not judge(syllable):
        raise SystemExit("internal verification failed")

    if args.raw:
        print(syllable)
    else:
        print(f"[+] syllable: {syllable}")
        print(f"[+] FLAG: {FLAG_TEMPLATE.format(syllable=syllable)}")


if __name__ == "__main__":
    main()
