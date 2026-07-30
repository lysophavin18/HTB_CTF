#!/usr/bin/env python3
import argparse
import hashlib
import re
import struct
from pathlib import Path

MASK = 0xffffffffffffffff
IMAGE_BASE = 0x140000000
RDATA_VA = 0x14001d000
RDATA_OFF = 0x1b000
REGION_TABLE_VA = 0x14001d680
REGION_TABLE_OFF = REGION_TABLE_VA - RDATA_VA + RDATA_OFF
REGION_HASH_COUNT = 32
EXPECTED_RESOLVER_KEY = 0xf07ec6a4
API_CONSTANTS = [
    0xfcb63f6c8bfbd444,
    0x9b8d379698a0e539,
    0x09a59e767715229b,
    0xea358b4eacef0fd5,
    0xe2d88d6a12e875cf,
    0x0bfc5f669fa5433d,
    0x1cfa292ed331480d,
    0x179cabdf12809b54,
    0xd25754c53431c4b8,
]
API_NAMES = [
    "OpenProcess",
    "VirtualAllocEx",
    "WriteProcessMemory",
    "VirtualProtectEx",
    "CreateRemoteThread",
    "CreateToolhelp32Snapshot",
    "Process32First",
    "Process32Next",
    "VirtualFreeEx",
]

def ror64(value, amount):
    return ((value >> amount) | ((value << (64 - amount)) & MASK)) & MASK

def hash_name(value):
    if isinstance(value, str):
        data = value.encode()
    else:
        data = bytes(value)
    h = 0xcbf29ce484222325
    prime = 0x100000001b3
    for c in data:
        if 0x60 < c <= 0x7a:
            c -= 0x20
        h ^= c
        h = (h * prime) & MASK
        h = ror64(h, 13)
    h ^= h >> 33
    h = (h * 0xff51afd7ed558ccd) & MASK
    h ^= h >> 33
    h = (h * 0xc4ceb9fe1a85ec53) & MASK
    h ^= h >> 33
    return h & MASK

def load_region_table(exe_path):
    data = Path(exe_path).read_bytes()
    return [
        struct.unpack_from("<Q", data, REGION_TABLE_OFF + i * 8)[0]
        for i in range(REGION_HASH_COUNT)
    ]

def weekday_index(name):
    weekdays = ["Monday", "Tuesday", "Wednesday", "Thursday", "Friday", "Saturday", "Sunday"]
    try:
        return weekdays.index(name) + 1
    except ValueError:
        return 1

def conditional_xor(value, mask, flag):
    return value ^ mask if flag == "1" else value

def pack_timestamp(weekday, month, day, year, hour, minute, second, index):
    flags = f"{index:05b}"
    hour = conditional_xor(hour, 12, flags[0])
    minute = conditional_xor(minute, 30, flags[1])
    second = conditional_xor(second, 30, flags[2])
    month = conditional_xor(month, 16, flags[3])
    day = conditional_xor(day, 6, flags[4])
    packed = (
        (hour << 27)
        | (minute << 21)
        | (second << 15)
        | (month << 10)
        | (day << 6)
        | (year - 1990)
    )
    w = weekday_index(weekday)
    return bytes([
        ((packed >> 24) & 0xff) ^ w,
        ((packed >> 16) & 0xff) ^ w,
        ((packed >> 8) & 0xff) ^ w,
        (packed & 0xff) ^ w,
    ])

def derive_resolver_key():
    by_key = {}
    for const in API_CONSTANTS:
        for api in API_NAMES:
            key = const ^ hash_name(api)
            by_key.setdefault(key, []).append(api)
    return max(by_key.items(), key=lambda item: len(set(item[1])))

def audit_log(exe_path, log_path, anti_key=EXPECTED_RESOLVER_KEY):
    table = load_region_table(exe_path)
    table_index = {value: i for i, value in enumerate(table)}
    key_bytes = anti_key.to_bytes(4, "big")
    hidden = bytearray()
    matches = []
    line_re = re.compile(
        rb"^([^,]{1,63}),\s+(\d+)/(\d+)/(\d+)\s+(\d+):(\d+):(\d+)\s+(\S{1,15})\s+(\S{1,15})"
    )
    for raw in Path(log_path).read_bytes().splitlines(keepends=False):
        if b"Region=" not in raw:
            continue
        region = raw.split(b"Region=", 1)[1]
        if region.endswith(b"\r"):
            region = region[:-1]
        digest = hash_name(region)
        index = table_index.get(digest)
        if index is None:
            continue
        m = line_re.match(raw.rstrip(b"\r"))
        if not m:
            continue
        weekday = m.group(1).decode()
        month, day, year, hour, minute, second = map(int, m.groups()[1:7])
        chunk = pack_timestamp(weekday, month, day, year, hour, minute, second, index)
        decoded = bytes(chunk[i] ^ key_bytes[i] for i in range(4))
        hidden.extend(decoded)
        matches.append((region.decode(errors="replace"), index, decoded))
    return matches, bytes(hidden)

def main():
    parser = argparse.ArgumentParser(description="Audit CorpSyncAudit log trigger path")
    parser.add_argument("exe", nargs="?", default="CorpSyncAudit.exe")
    parser.add_argument("log", nargs="?", default="sync_20260412_175646.log")
    args = parser.parse_args()

    exe_path = Path(args.exe)
    log_path = Path(args.log)
    print(f"[+] exe sha256: {hashlib.sha256(exe_path.read_bytes()).hexdigest()}")
    print(f"[+] log sha256: {hashlib.sha256(log_path.read_bytes()).hexdigest()}")

    key, api_hits = derive_resolver_key()
    print(f"[+] dynamic resolver key: 0x{key:08x}")
    print("[+] resolved injection imports:")
    for api in sorted(set(api_hits), key=API_NAMES.index):
        print(f"    - {api}")

    matches, payload = audit_log(exe_path, log_path, key)
    print(f"[+] matching Region= trigger records: {len(matches)}")
    for region, index, decoded in matches:
        print(f"    - {region}: index={index:02d}, bytes={decoded.hex()}")

    if payload:
        print(f"[+] hidden payload ({len(payload)} bytes): {payload.hex()}")
        if b"HTB{" in payload:
            flag = payload[payload.index(b"HTB{"):].split(b"}", 1)[0] + b"}"
            print(f"[+] FLAG: {flag.decode()}")
    else:
        print("[-] no hidden payload was assembled from the provided log")
        print("[-] the binary still contains the backdoor path: explorer.exe injection and localhost:4445 SYNC_TEST channel")

if __name__ == "__main__":
    main()
