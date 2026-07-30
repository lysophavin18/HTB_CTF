# First Mark

## Category

ReverseEnginner

## Summary

`first-mark.elf` is a stripped 32-bit little-endian RISC-V ELF.  The validator
uses four undocumented custom instructions.  Three data tables in `.rodata`
drive a 16-byte check.

The recovered First Mark is:

```text
cut_f0r_th3_P1NT
```

Wrapped in the expected CTF format:

```text
MPTC{cut_f0r_th3_P1NT}
```

## Technique

1. Triaged the binary with `file`, `readelf`, `strings`, and `llvm-objdump`.
2. Located the validation loop at `0x200000d0`.
3. Identified four custom RISC-V instructions in the custom opcode space:
   - custom-0/funct3=0: byte rotate-right by `rs2 & 7`
   - custom-0/funct3=1: GF(2^8) multiply using AES polynomial `0x11b`
   - custom-1/funct7=0: hinted xor/carry state rune
   - custom-1/funct7=1: compare/attest side effect
4. Extracted the three 16-byte tables from `.rodata`.
5. Inverted the hinted third rune from the expected table, then brute-forced
   the one valid byte per position through the first two runes.

## Key commands

```bash
file first-mark.elf
readelf -h -S first-mark.elf
strings -a -tx first-mark.elf
llvm-objdump -d -s first-mark.elf
python3 solve.py first-mark.elf
```

## Solve script usage

```bash
python3 ReverseEnginner/FirstMark/solve.py ReverseEnginner/FirstMark/first-mark.elf
```

Expected output:

```text
[+] First Mark: cut_f0r_th3_P1NT
[+] FLAG: MPTC{cut_f0r_th3_P1NT}
```

## Final flag

```text
MPTC{cut_f0r_th3_P1NT}
```
