#!/usr/bin/env python3
import struct

MASK = 0xFFFFFFFF
C1 = 0x85EBCA6B
C2 = 0xC2B2AE35

# Native constants recovered from libproofmark.x86_64.so .rodata.
CERTIFICATE = struct.pack("<IIII", 83, 67, 55, 462)
ENCRYPTED_FLAG = bytes.fromhex(
    "2a53db7ba35d34f55f59745e0043881ca1136fb7f8d73f79c1b0af1a"
)

# VM bytecode copied in Proofmark::certificate()/submit() from .rodata
# chunks at 0x550,0x500,0x540,0x520,0x510 plus the final immediate tail.
VM_CODE = bytes.fromhex(
    "7a00777243537a01000000001102d301021600682d005e03018400034d0005c1"
    "00b979379e1a3700e701680e009f00334ab5d11a37003c290300b60310840003"
    "02006bcaeb85290300b6030d840003020035aeb2c2290300b60310840003f5"
)


def rol32(x, n):
    return ((x << n) | (x >> (32 - n))) & MASK


def vm_hash(data: bytes) -> int:
    r = [0] * 32
    stack = []
    pc = 0
    while True:
        op = VM_CODE[pc]
        if op == 0x7A:  # mov reg, imm32
            r[VM_CODE[pc + 1]] = struct.unpack_from("<I", VM_CODE, pc + 2)[0]
            pc += 6
        elif op == 0x11:  # mov reg, len(input)
            r[VM_CODE[pc + 1]] = len(data)
            pc += 2
        elif op == 0xD3:  # if reg[a] < reg[b] jmp imm16
            target = VM_CODE[pc + 3] | (VM_CODE[pc + 4] << 8)
            pc = target if r[VM_CODE[pc + 1]] < r[VM_CODE[pc + 2]] else pc + 5
        elif op == 0x68:  # jmp imm16
            pc = VM_CODE[pc + 1] | (VM_CODE[pc + 2] << 8)
        elif op == 0x5E:  # load input byte
            dst, src = VM_CODE[pc + 1], VM_CODE[pc + 2]
            r[dst] = data[r[src]] if r[src] < len(data) else 0
            pc += 3
        elif op == 0x84:  # xor reg, reg
            r[VM_CODE[pc + 1]] = (r[VM_CODE[pc + 1]] ^ r[VM_CODE[pc + 2]]) & MASK
            pc += 3
        elif op == 0x4D:  # rol reg, imm8
            r[VM_CODE[pc + 1]] = rol32(r[VM_CODE[pc + 1]], VM_CODE[pc + 2])
            pc += 3
        elif op == 0xC1:  # add reg, imm32
            r[VM_CODE[pc + 1]] = (r[VM_CODE[pc + 1]] + struct.unpack_from("<I", VM_CODE, pc + 2)[0]) & MASK
            pc += 6
        elif op == 0xE7:  # inc reg
            r[VM_CODE[pc + 1]] = (r[VM_CODE[pc + 1]] + 1) & MASK
            pc += 2
        elif op == 0x9F:  # xor reg, imm32
            r[VM_CODE[pc + 1]] = (r[VM_CODE[pc + 1]] ^ struct.unpack_from("<I", VM_CODE, pc + 2)[0]) & MASK
            pc += 6
        elif op == 0x1A:  # call imm16
            stack.append(pc + 3)
            pc = VM_CODE[pc + 1] | (VM_CODE[pc + 2] << 8)
        elif op == 0x29:  # mov reg, reg
            r[VM_CODE[pc + 1]] = r[VM_CODE[pc + 2]]
            pc += 3
        elif op == 0xB6:  # shr reg, imm8
            r[VM_CODE[pc + 1]] = (r[VM_CODE[pc + 1]] >> VM_CODE[pc + 2]) & MASK
            pc += 3
        elif op == 0x02:  # imul reg, imm32
            r[VM_CODE[pc + 1]] = (r[VM_CODE[pc + 1]] * struct.unpack_from("<I", VM_CODE, pc + 2)[0]) & MASK
            pc += 6
        elif op == 0xF5:  # ret
            pc = stack.pop()
        elif op == 0x3C:  # halt/return reg0
            return r[0]
        else:
            raise RuntimeError(f"unknown VM opcode {op:#x} at {pc:#x}")


def fmix(x: int) -> int:
    x &= MASK
    x ^= x >> 16
    x = (x * C1) & MASK
    x ^= x >> 13
    x = (x * C2) & MASK
    return (x ^ (x >> 16)) & MASK


def prng_byte(state: int):
    state = (state + C2) & MASK
    y = state ^ (state >> 16)
    state = (y * C1) & MASK
    y = state ^ (state >> 13)
    pre_final = (y * C2) & MASK
    out = (pre_final >> 24) & 0xFF
    state = (pre_final ^ (pre_final >> 16)) & MASK
    return state, out


def decrypt_flag(seed: int) -> bytes:
    state = seed
    for _ in range(0x124F80 // 2):
        state = fmix((state + C2) & MASK)
        state = fmix((state + C2) & MASK)
    state = fmix((state ^ C1) & MASK)
    out = bytearray()
    for c in ENCRYPTED_FLAG:
        state, k = prng_byte(state)
        out.append(c ^ k)
    return bytes(out)


if __name__ == "__main__":
    seed = vm_hash(CERTIFICATE)
    flag = decrypt_flag(seed).decode()
    print(f"certificate ints: {struct.unpack('<IIII', CERTIFICATE)}")
    print(f"seed: 0x{seed:08x} ({seed})")
    print(f"[+] FLAG: {flag}")
