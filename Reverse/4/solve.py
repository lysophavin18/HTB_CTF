#!/usr/bin/env python3
import argparse
from pathlib import Path

CODE_OFFSET = 0xE80
CODE_SIZE = 0x131E
SBOX_OFF = 0x10C4
KEYS_OFF = 0x11C4
TARGET_OFF = 0x12E4
FLAG_MASK_OFF = 0x1304
FLAG_LEN = 0x1A
BLOCK_LEN = 32


def load_firmware(path: Path) -> bytes:
    blob = path.read_bytes()
    return blob[CODE_OFFSET:CODE_OFFSET + CODE_SIZE]


def decode_instruction(code: bytes, pc: int):
    b0, b1, b2, op = code[pc:pc + 4]
    imm = b0 | (b1 << 8)
    signed = imm - 0x10000 if imm & 0x8000 else imm
    src = b2 & 0x0F
    dst = b2 >> 4
    src2 = b0 & 0x0F
    return op, dst, src, src2, imm, signed


def execute_segment(code: bytes, start_pc: int, stop_pc: int, regs, mem):
    pc = start_pc
    zero = 0

    while pc != stop_pc:
        op, dst, src, src2, imm, signed = decode_instruction(code, pc)
        pc += 4

        if op == 0x3A:      # load immediate
            regs[dst] = imm
        elif op == 0x52:    # xor
            zero = int(regs[src] == regs[src2])
            regs[dst] = (regs[src] ^ regs[src2]) & 0xFFFFFFFF
        elif op == 0x80:    # add immediate
            regs[dst] = (regs[src] + signed) & 0xFFFFFFFF
            zero = int(regs[dst] == 0)
        elif op == 0x90:    # compare
            zero = int(regs[src] == regs[src2])
        elif op == 0xA2:    # jump if compare was false
            if not zero:
                pc += signed
        elif op == 0xC4:    # byte load from VM memory
            regs[dst] = mem[(signed + regs[src]) & 0xFFFF]
        elif op == 0xC5:    # byte store to VM memory
            mem[(signed + regs[src]) & 0xFFFF] = regs[dst] & 0xFF
        else:
            raise RuntimeError(f"unexpected opcode 0x{op:02x} in linear segment at 0x{pc - 4:x}")


def linear_layer(code: bytes, state: bytes) -> bytes:
    regs = [0] * 16
    mem = [0] * 0x10000
    mem[:BLOCK_LEN] = state
    regs[8] = BLOCK_LEN

    # 0x70 starts the xor-mixing layer. 0x1030 is just after it copies
    # scratch bytes 0x80..0x9f back to state bytes 0..0x1f.
    execute_segment(code, 0x70, 0x1030, regs, mem)
    return bytes(mem[:BLOCK_LEN])


def invert_binary_matrix(rows, n):
    augmented = [rows[i] | (1 << (n + i)) for i in range(n)]

    for col in range(n):
        pivot = next(row for row in range(col, n) if (augmented[row] >> col) & 1)
        augmented[col], augmented[pivot] = augmented[pivot], augmented[col]

        for row in range(n):
            if row != col and ((augmented[row] >> col) & 1):
                augmented[row] ^= augmented[col]

    return [(augmented[i] >> n) & ((1 << n) - 1) for i in range(n)]


def apply_matrix(rows, vector):
    output = []
    for mask in rows:
        value = 0
        while mask:
            bit = mask & -mask
            value ^= vector[bit.bit_length() - 1]
            mask ^= bit
        output.append(value & 0xFF)
    return bytes(output)


def build_inverse_linear_layer(code: bytes):
    rows = []
    columns = []

    for idx in range(BLOCK_LEN):
        basis = bytearray(BLOCK_LEN)
        basis[idx] = 1
        columns.append(linear_layer(code, bytes(basis)))

    for row in range(BLOCK_LEN):
        mask = 0
        for col, result in enumerate(columns):
            if result[row] & 1:
                mask |= 1 << col
        rows.append(mask)

    return invert_binary_matrix(rows, BLOCK_LEN)


def recover_voice_and_flag(code: bytes):
    sbox = code[SBOX_OFF:SBOX_OFF + 256]
    inverse_sbox = [0] * 256
    for plain, enc in enumerate(sbox):
        inverse_sbox[enc] = plain

    inverse_linear = build_inverse_linear_layer(code)
    keys = [
        code[KEYS_OFF + round_idx * BLOCK_LEN:KEYS_OFF + (round_idx + 1) * BLOCK_LEN]
        for round_idx in range(9)
    ]

    state = bytes(code[TARGET_OFF:TARGET_OFF + BLOCK_LEN])

    for round_idx in range(8, 0, -1):
        state = bytes(a ^ b for a, b in zip(state, keys[round_idx]))
        state = apply_matrix(inverse_linear, state)
        state = bytes(inverse_sbox[byte] for byte in state)

    voice = bytes(a ^ b for a, b in zip(state, keys[0]))
    flag_mask = code[FLAG_MASK_OFF:FLAG_MASK_OFF + FLAG_LEN]
    flag = bytes(a ^ b for a, b in zip(voice, flag_mask))
    return voice, flag


def main():
    parser = argparse.ArgumentParser(description="Solve the Cinder Engine VM challenge")
    parser.add_argument("binary", nargs="?", default="cinder", help="path to the cinder ELF")
    args = parser.parse_args()

    code = load_firmware(Path(args.binary))
    voice, flag = recover_voice_and_flag(code)

    print(f"[+] voice hex: {voice.hex()}")
    print(f"[+] FLAG: {flag.decode()}")


if __name__ == "__main__":
    main()
