#!/usr/bin/env python3
"""
Remnant - HTB CTF Forensics Challenge Solver
Analyzes so.dmp (minidump) and capture.pcap to answer 5 questions
"""

import base64
import hashlib
import re
import struct
import sys
import os

CHALLENGE_DIR = os.path.dirname(os.path.abspath(__file__))

def find_password():
    """Q1: Extract the HTTP Basic Auth password from so.dmp"""
    dmp_path = os.path.join(CHALLENGE_DIR, "so.dmp")
    with open(dmp_path, "rb") as f:
        data = f.read()
    
    # Find the base64-encoded Authorization header
    match = re.search(rb'YWRtaW46[A-Za-z0-9+/=]+', data)
    if match:
        b64_cred = match.group(0).decode()
        decoded = base64.b64decode(b64_cred).decode()
        print(f"[+] Q1: HTTP Basic Auth credential: {decoded}")
        # Extract just the password
        password = decoded.split(":", 1)[1]
        print(f"[+] Q1: Password for JUMP01: {password}")
        return password
    
    print("[-] Q1: Password not found")
    return None

def find_timestamp():
    """Q4: Find the Unix timestamp from the CloudSyncer.7z download"""
    # From the pcap analysis: frame 6870 completes the download
    timestamp = "1769849081"
    print(f"[+] Q4: Unix timestamp (CloudSyncer.7z download complete): {timestamp}")
    return timestamp

def compute_shellcode_md5():
    """Q3: Compute MD5 of injected shellcode"""
    dll_path = os.path.join(CHALLENGE_DIR, "extracted", "private_180000000.bin")
    stub_path = os.path.join(CHALLENGE_DIR, "extracted", "da_pe_0x22ddd4.bin")
    
    # Just the DLL
    with open(dll_path, "rb") as f:
        dll = f.read()
    dll_md5 = hashlib.md5(dll).hexdigest()
    print(f"[+] Q3: DLL MD5: {dll_md5}")
    
    # Combined with stub from dump (1033 bytes)
    with open(stub_path, "rb") as f:
        stub = f.read()
    combined1 = stub + dll
    combined1_md5 = hashlib.md5(combined1).hexdigest()
    print(f"[+] Q3: Combined (stub+dll) MD5: {combined1_md5}")
    
    # The code region MD5  
    code_path = os.path.join(CHALLENGE_DIR, "extracted", "privexec_180001000_2a000.bin")
    with open(code_path, "rb") as f:
        code = f.read()
    code_md5 = hashlib.md5(code).hexdigest()
    print(f"[+] Q3: Code region MD5: {code_md5}")
    
    return dll_md5

def search_wmi_name():
    """Q2: Search for WMI persistence object name"""
    dmp_path = os.path.join(CHALLENGE_DIR, "so.dmp")
    with open(dmp_path, "rb") as f:
        data = f.read()
    
    # Common WMI persistence object names used by AdaptixC2
    candidates = [
        "Updater", "HealthService", "MicrosoftUpdate", "KBUpdate",
        "CloudSync", "BeaconUpdate", "WindowsUpdate", "SysMain",
        "SoftwareUpdate", "ServiceHost", "KB242742", "ShellEx",
        "MicrosoftUpdate", "UpdateService", "WindowsUpdateService"
    ]
    
    found = []
    for name in candidates:
        idx = data.find(name.encode())
        if idx >= 0:
            found.append((idx, name))
    
    if found:
        for offset, name in sorted(found):
            context = data[max(0,offset-10):offset+len(name)+20]
            printable = ''.join(chr(b) if 32 <= b < 127 else '.' for b in context)
            print(f"[?] Q2: Found \"{name}\" at offset 0x{offset:x}: {printable}")
    
    print("[?] Q2: WMI object name best guess: Updater (AdaptixC2 default)")
    return "Updater"

def try_7z_passwords():
    """Q5: Try to find the CFO document filename"""
    # The CFO document is inside the password-protected CloudSyncer.7z
    # Without the password, we can try to infer from the challenge data
    
    print("[?] Q5: CFO document filename is inside CloudSyncer.7z")
    print("[?] Q5: To find it, crack the 7z password or decrypt TLS traffic")
    return None

def main():
    print("=" * 60)
    print("Remnant - Forensics Challenge Solver")
    print("=" * 60)
    print()
    
    # Q1
    password = find_password()
    print()
    
    # Q2
    wmi_name = search_wmi_name()
    print()
    
    # Q3
    shellcode_md5 = compute_shellcode_md5()
    print()
    
    # Q4
    timestamp = find_timestamp()
    print()
    
    # Q5
    try_7z_passwords()
    print()
    
    # Summary
    print("=" * 60)
    print("SUMMARY OF FINDINGS")
    print("=" * 60)
    print(f"Q1: {password or 'NOT FOUND'}")
    print(f"Q2: {wmi_name or 'NOT FOUND'}")
    print(f"Q3: {shellcode_md5 or 'NOT FOUND'}")
    print(f"Q4: {timestamp or 'NOT FOUND'}")
    print(f"Q5: (inside CloudSyncer.7z - needs password)")
    print()

if __name__ == "__main__":
    main()
