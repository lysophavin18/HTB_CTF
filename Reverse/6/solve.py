#!/usr/bin/env python3
import argparse
import os
import shutil
import subprocess
import tempfile

MOD = 1 << 64
CHECK_CONST = 0xB8491337C0DEBABE
XOR_CONST = 0xA5A5A5A5DEADBEEF
MUL_CONST = 0x100000001B3

def ror64(value, bits):
    return ((value >> bits) | (value << (64 - bits))) & (MOD - 1)

def recover_key_bytes():
    inv_mul = pow(MUL_CONST, -1, MOD)
    before_not = (~CHECK_CONST) & (MOD - 1)
    before_mul = (before_not * inv_mul) & (MOD - 1)
    before_rol = ror64(before_mul, 17)
    key = before_rol ^ XOR_CONST
    return key.to_bytes(8, "little")

def run_binary(binary_path, key_bytes):
    with tempfile.TemporaryDirectory() as tmp:
        exe = os.path.join(tmp, "secondhand")
        shutil.copyfile(binary_path, exe)
        os.chmod(exe, 0o755)
        proc = subprocess.run([exe], input=key_bytes + b"\n", capture_output=True, check=False)
        return proc.stdout.decode("utf-8", errors="replace"), proc.stderr.decode("utf-8", errors="replace")

def main():
    parser = argparse.ArgumentParser(description="Solve the Secondhand reverse engineering challenge")
    parser.add_argument("binary", nargs="?", default="secondhand", help="Path to the secondhand ELF")
    parser.add_argument("--no-run", action="store_true", help="Only print the recovered input")
    args = parser.parse_args()

    key = recover_key_bytes()
    print("[+] input hex:", key.hex())
    print("[+] input repr:", repr(key))

    if not args.no_run:
        stdout, stderr = run_binary(args.binary, key)
        print("[+] program stdout:")
        print(stdout, end="")
        if stderr:
            print("[+] program stderr:")
            print(stderr, end="")
        for line in stdout.splitlines():
            if line.startswith("HTB{"):
                print("[+] FLAG:", line)
                break

if __name__ == "__main__":
    main()
