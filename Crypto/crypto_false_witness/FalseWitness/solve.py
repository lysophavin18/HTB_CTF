#!/usr/bin/env python3
import argparse
import re
import socket
import sys

from Crypto.Cipher import AES
from Crypto.Util.Padding import unpad


P = 0xCD4A96D3B7FA7251A1BB765933FB676FCAE8C9026682E34F779122DFD66915BB
N = 256
GENERATOR = P - 1


class Remote:
    def __init__(self, host: str, port: int, timeout: float = 10.0):
        self.sock = socket.create_connection((host, port), timeout=timeout)
        self.sock.settimeout(timeout)
        self.buffer = bytearray()

    def recv_until(self, marker: bytes) -> bytes:
        while marker not in self.buffer:
            chunk = self.sock.recv(4096)
            if not chunk:
                raise EOFError(f"Connection closed before receiving {marker!r}")
            self.buffer.extend(chunk)

        end = self.buffer.index(marker) + len(marker)
        data = bytes(self.buffer[:end])
        del self.buffer[:end]
        return data

    def send_line(self, value: str | int) -> None:
        self.sock.sendall(str(value).encode() + b"\n")

    def close(self) -> None:
        self.sock.close()


def parse_ciphertext(banner: bytes) -> bytes:
    matches = re.findall(rb"\b[0-9a-fA-F]{32,}\b", banner)
    if not matches:
        raise ValueError("Could not find ciphertext in server banner")
    return bytes.fromhex(matches[-1].decode())


def recover_key(remote: Remote) -> bytes:
    bits = []

    for index in range(N):
        remote.recv_until(b"> ")
        remote.send_line(1)
        remote.recv_until(b"Enter offset: ")
        remote.send_line(index)
        response = remote.recv_until(b"\n")
        match = re.search(rb"Oracle result:\s*(\d+)", response)
        if not match:
            raise ValueError(f"Could not parse oracle response for bit {index}: {response!r}")

        value = int(match.group(1))
        bit = int(value in (1, P - 1))
        bits.append(bit)

    key_integer = int("".join(map(str, bits)), 2)
    return key_integer.to_bytes(32, "big")


def main() -> None:
    parser = argparse.ArgumentParser(
        description="Solve the CNCC 2026 Crypto challenge False Witness"
    )
    parser.add_argument("host", help="Challenge host")
    parser.add_argument("port", type=int, help="Challenge port")
    parser.add_argument("--timeout", type=float, default=10.0)
    args = parser.parse_args()

    remote = Remote(args.host, args.port, args.timeout)
    try:
        banner = remote.recv_until(b"Before we start, give me the hashing generator: ")
        ciphertext = parse_ciphertext(banner)
        remote.send_line(GENERATOR)

        key = recover_key(remote)
        plaintext = unpad(AES.new(key, AES.MODE_ECB).decrypt(ciphertext), 16)

        print(f"[+] AES key: {key.hex()}")
        try:
            flag = plaintext.decode()
        except UnicodeDecodeError:
            flag = repr(plaintext)
        print(f"[+] FLAG: {flag}")
    finally:
        remote.close()


if __name__ == "__main__":
    try:
        main()
    except (OSError, EOFError, ValueError) as exc:
        print(f"[-] Error: {exc}", file=sys.stderr)
        sys.exit(1)
