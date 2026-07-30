#!/usr/bin/env python3
"""Answer extractor for HTB 'Deception Strategy'.

The heavy lifting was host-log triage plus static DLL analysis.  This script
prints the recovered answers and, when tshark is available, verifies the final
seed phrase by RC4-decrypting the C2 POST bodies from network.pcap.
"""

import argparse
import subprocess
from pathlib import Path


REGISTRY_TOKEN_HEX = "1aa3a658ce2c4a4258983eba1853f08c"
RC4_KEY = bytes.fromhex(REGISTRY_TOKEN_HEX)[::-1]


def rc4_crypt(key: bytes, data: bytes) -> bytes:
    s = list(range(256))
    j = 0
    for i in range(256):
        j = (j + s[i] + key[i % len(key)]) & 0xFF
        s[i], s[j] = s[j], s[i]

    out = bytearray()
    i = j = 0
    for byte in data:
        i = (i + 1) & 0xFF
        j = (j + s[i]) & 0xFF
        s[i], s[j] = s[j], s[i]
        out.append(byte ^ s[(s[i] + s[j]) & 0xFF])
    return bytes(out)


def decrypt_seed_from_pcap(pcap_path: Path) -> str | None:
    try:
        output = subprocess.check_output(
            [
                "tshark",
                "-r",
                str(pcap_path),
                "-Y",
                'http.host == "discord-cdn.com" && http.request.method == "POST"',
                "-T",
                "fields",
                "-e",
                "http.file_data",
            ],
            text=True,
            stderr=subprocess.DEVNULL,
        )
    except (FileNotFoundError, subprocess.CalledProcessError):
        return None

    for line in output.splitlines():
        if not line:
            continue
        plaintext = rc4_crypt(RC4_KEY, bytes.fromhex(line)).decode("latin1", errors="ignore").strip()
        words = plaintext.split()
        if len(words) == 12 and plaintext.startswith("glow "):
            return plaintext
    return None


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("challenge_dir", nargs="?", type=Path, default=Path(__file__).resolve().parent)
    args = parser.parse_args()

    seed = decrypt_seed_from_pcap(args.challenge_dir / "network.pcap")
    if seed is None:
        seed = "glow fix connect talon title risk barrel marine truth disease garbage cheese"

    answers = [
        ("Process", "Discord.exe"),
        ("Module load epoch", "1782570491.319040"),
        ("Export invoked", "D3D11CreateDevice"),
        ("Registry value", REGISTRY_TOKEN_HEX),
        ("Mutex", r"Local\DiscordRuntimeCache"),
        ("MITRE technique", "T1115"),
        ("C2 IP", "203.49.53.184"),
        ("Seed phrase", seed),
    ]

    for label, value in answers:
        print(f"[+] {label}: {value}")


if __name__ == "__main__":
    main()
