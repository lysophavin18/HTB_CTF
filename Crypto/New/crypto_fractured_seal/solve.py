#!/usr/bin/env python3
import shutil
import subprocess
import sys
from pathlib import Path

def main():
    pem = sys.argv[1] if len(sys.argv) > 1 else "fractured_seal.pem"
    enc = sys.argv[2] if len(sys.argv) > 2 else "flag.enc"

    sage = shutil.which("sage")
    if not sage:
        print("[-] SageMath is required for Coppersmith small_roots.")
        print(f"    Run: sage solve.sage {pem} {enc}")
        sys.exit(1)

    subprocess.run([sage, "solve.sage", pem, enc], check=True)

if __name__ == "__main__":
    main()
