#!/usr/bin/env python3
"""
Ashbyte Arcade — Full Crystal Solve
Uses C brute-force to recover rk[2], then derives master key,
encrypts winning state, and submits to /api/load.
"""

import requests
import subprocess
import struct
import time
import os

TARGET = "http://154.57.164.78:30758"

SBOX = [0x63, 0x7C, 0x77, 0x7B, 0xF2, 0x6B, 0x6F, 0xC5, 0x30, 0x01, 0x67, 0x2B, 
        0xFE, 0xD7, 0xAB, 0x76, 0xCA, 0x82, 0xC9, 0x7D, 0xFA, 0x59, 0x47, 0xF0, 
        0xAD, 0xD4, 0xA2, 0xAF, 0x9C, 0xA4, 0x72, 0xC0, 0xB7, 0xFD, 0x93, 0x26, 
        0x36, 0x3F, 0xF7, 0xCC, 0x34, 0xA5, 0xE5, 0xF1, 0x71, 0xD8, 0x31, 0x15, 
        0x04, 0xC7, 0x23, 0xC3, 0x18, 0x96, 0x05, 0x9A, 0x07, 0x12, 0x80, 0xE2, 
        0xEB, 0x27, 0xB2, 0x75, 0x09, 0x83, 0x2C, 0x1A, 0x1B, 0x6E, 0x5A, 0xA0, 
        0x52, 0x3B, 0xD6, 0xB3, 0x29, 0xE3, 0x2F, 0x84, 0x53, 0xD1, 0x00, 0xED, 
        0x20, 0xFC, 0xB1, 0x5B, 0x6A, 0xCB, 0xBE, 0x39, 0x4A, 0x4C, 0x58, 0xCF, 
        0xD0, 0xEF, 0xAA, 0xFB, 0x43, 0x4D, 0x33, 0x85, 0x45, 0xF9, 0x02, 0x7F, 
        0x50, 0x3C, 0x9F, 0xA8, 0x51, 0xA3, 0x40, 0x8F, 0x92, 0x9D, 0x38, 0xF5, 
        0xBC, 0xB6, 0xDA, 0x21, 0x10, 0xFF, 0xF3, 0xD2, 0xCD, 0x0C, 0x13, 0xEC, 
        0x5F, 0x97, 0x44, 0x17, 0xC4, 0xA7, 0x7E, 0x3D, 0x64, 0x5D, 0x19, 0x73, 
        0x60, 0x81, 0x4F, 0xDC, 0x22, 0x2A, 0x90, 0x88, 0x46, 0xEE, 0xB8, 0x14, 
        0xDE, 0x5E, 0x0B, 0xDB, 0xE0, 0x32, 0x3A, 0x0A, 0x49, 0x06, 0x24, 0x5C, 
        0xC2, 0xD3, 0xAC, 0x62, 0x91, 0x95, 0xE4, 0x79, 0xE7, 0xC8, 0x37, 0x6D, 
        0x8D, 0xD5, 0x4E, 0xA9, 0x6C, 0x56, 0xF4, 0xEA, 0x65, 0x7A, 0xAE, 0x08, 
        0xBA, 0x78, 0x25, 0x2E, 0x1C, 0xA6, 0xB4, 0xC6, 0xE8, 0xDD, 0x74, 0x1F, 
        0x4B, 0xBD, 0x8B, 0x8A, 0x70, 0x3E, 0xB5, 0x66, 0x48, 0x03, 0xF6, 0x0E, 
        0x61, 0x35, 0x57, 0xB9, 0x86, 0xC1, 0x1D, 0x9E, 0xE1, 0xF8, 0x98, 0x11, 
        0x69, 0xD9, 0x8E, 0x94, 0x9B, 0x1E, 0x87, 0xE9, 0xCE, 0x55, 0x28, 0xDF, 
        0x8C, 0xA1, 0x89, 0x0D, 0xBF, 0xE6, 0x42, 0x68, 0x41, 0x99, 0x2D, 0x0F, 
        0xB0, 0x54, 0xBB, 0x16]

INV_SBOX = [0]*256
for i in range(256): INV_SBOX[SBOX[i]] = i

RCON = [0x01, 0x02, 0x04, 0x08, 0x10, 0x20, 0x40, 0x80, 0x1B, 0x36]

def xtime(a):
    return ((a << 1) ^ 0x1B) & 0xFF if (a & 0x80) else (a << 1)

def imc_row(r):
    res = list(r)
    u = xtime(xtime(res[0] ^ res[2]))
    v = xtime(xtime(res[1] ^ res[3]))
    res[0] ^= u; res[1] ^= v; res[2] ^= u; res[3] ^= v
    t = res[0] ^ res[1] ^ res[2] ^ res[3]
    x = res[0]
    return [res[0] ^ t ^ xtime(res[0] ^ res[1]),
            res[1] ^ t ^ xtime(res[1] ^ res[2]),
            res[2] ^ t ^ xtime(res[2] ^ res[3]),
            res[3] ^ t ^ xtime(res[3] ^ x)]

def mc_row(r):
    t = r[0] ^ r[1] ^ r[2] ^ r[3]
    u = r[0]
    return [r[0] ^ t ^ xtime(r[0] ^ r[1]),
            r[1] ^ t ^ xtime(r[1] ^ r[2]),
            r[2] ^ t ^ xtime(r[2] ^ r[3]),
            r[3] ^ t ^ xtime(r[3] ^ u)]

def sub_bytes(s, sb=SBOX):
    return [[sb[v] for v in row] for row in s]

def shift_rows(s):
    res = [row[:] for row in s]
    res[0][1],res[1][1],res[2][1],res[3][1]=res[1][1],res[2][1],res[3][1],res[0][1]
    res[0][2],res[1][2],res[2][2],res[3][2]=res[2][2],res[3][2],res[0][2],res[1][2]
    res[0][3],res[1][3],res[2][3],res[3][3]=res[3][3],res[0][3],res[1][3],res[2][3]
    return res

def inv_shift_rows(s):
    res = [row[:] for row in s]
    res[0][1],res[1][1],res[2][1],res[3][1]=res[3][1],res[0][1],res[1][1],res[2][1]
    res[0][2],res[1][2],res[2][2],res[3][2]=res[2][2],res[3][2],res[0][2],res[1][2]
    res[0][3],res[1][3],res[2][3],res[3][3]=res[1][3],res[2][3],res[3][3],res[0][3]
    return res

def add_rk(s, k):
    return [[a^b for a,b in zip(rs, rk)] for rs, rk in zip(s, k)]

def b2m(b):
    return [list(b[i:i+4]) for i in range(0,16,4)]

def m2b(m):
    return bytes(b for r in m for b in r)

def key_expansion(key):
    kc = [list(bytes(b)) for b in b2m(key)]
    i = 1
    while len(kc) < 12:
        w = list(kc[-1])
        if len(kc) % 4 == 0:
            w.append(w.pop(0))
            w = [SBOX[b] for b in w]
            w[0] ^= RCON[i]; i += 1
        w = [x^y for x,y in zip(w, kc[-4])]
        kc.append(w)
    return [kc[4*r:4*(r+1)] for r in range(3)]

def encrypt_block(p, rk):
    s = b2m(p)
    s = add_rk(s, rk[0])
    s = sub_bytes(s)
    s = shift_rows(s)
    s = [mc_row(r) for r in s]
    s = add_rk(s, rk[1])
    s = sub_bytes(s)
    s = shift_rows(s)
    s = [mc_row(r) for r in s]
    s = add_rk(s, rk[2])
    return m2b(s)

def encrypt(pt, key):
    from Crypto.Util.Padding import pad
    rk = key_expansion(key)
    pt = pad(pt, 16)
    return b''.join(encrypt_block(pt[i:i+16], rk) for i in range(0, len(pt), 16))

def pack_state(hp=5, sector=1, x=2, y=2, score=0, runes=None, deaths=0):
    if runes is None: runes = [0x16, 0x2B, 0x64, 0xFE]
    st = bytearray(16)
    st[0] = 0x4E; st[1]=hp; st[2]=sector; st[3]=x; st[4]=y
    st[5]=score&0xFF; st[6]=(score>>8)&0xFF; st[7]=(score>>16)&0xFF
    st[8:12] = bytes(b&0xFF for b in runes)
    st[12] = (sector*19 + x*7 + y*13 + st[5]) & 0xFF
    st[13] = deaths & 0xFF
    st[14] = (st[1]+st[2]+st[3]+st[4]+st[12]) & 0xFF
    lrc = 0; [lrc := lrc ^ b for b in st[:15]]; st[15] = lrc
    return bytes(st)

def winning_state():
    return pack_state(hp=5, sector=9, x=18, y=13, score=10_000_000,
                      runes=[0xC3, 0x7A, 0xB0, 0xAE], deaths=0)

def rk2_to_master_key(rk2):
    """Invert AES-128 key schedule to recover master key from rk[2]."""
    rkm = b2m(rk2)
    w8, w9, w10, w11 = rkm
    
    w7 = [w11[i] ^ w10[i] for i in range(4)]
    w6 = [w10[i] ^ w9[i] for i in range(4)]
    w5 = [w9[i] ^ w8[i] for i in range(4)]
    
    rw = list(w7); rw.append(rw.pop(0))
    sw = [SBOX[b] for b in rw]
    w4 = [sw[i] ^ RCON[2] ^ w8[i] for i in range(4)]
    
    w3 = [w7[i] ^ w6[i] for i in range(4)]
    w2 = [w6[i] ^ w5[i] for i in range(4)]
    w1 = [w5[i] ^ w4[i] for i in range(4)]
    
    rw = list(w3); rw.append(rw.pop(0))
    sw = [SBOX[b] for b in rw]
    w0 = [sw[i] ^ RCON[1] ^ w4[i] for i in range(4)]
    
    return bytes(w0 + w1 + w2 + w3)

def main():
    print("[*] Ashbyte Arcade — Full Crystal Solve")
    print(f"[*] Target: {TARGET}")
    
    # Step 1: Start a session
    r = requests.post(f"{TARGET}/api/start", json={})
    data = r.json()
    sid = data["session_id"]
    lives = data["lives"]
    print(f"[+] Session: {sid}")
    print(f"[+] Lives: {lives}")
    
    # Step 2: Get 16 chosen-plaintext encryptions
    pairs = []
    for life in range(lives):
        st = pack_state(hp=5, sector=life%8+1, x=life%18+1, y=life%13+1,
                       score=1000 + life*1000, deaths=life)
        
        r = requests.post(f"{TARGET}/api/death", json={
            "session_id": sid, "state_hex": st.hex()
        })
        data = r.json()
        if data.get("ok"):
            ct = bytes.fromhex(data["ciphertext"])
            pairs.append((st, ct))
            print(f"  [{life+1}/{lives}] Got ciphertext")
        else:
            print(f"  [{life+1}/{lives}] Failed: {data.get('error')}")
        time.sleep(0.2)
    
    print(f"[+] Got {len(pairs)} pairs")
    
    # Step 3: Write pairs to binary file for C cracker
    data_file = "/tmp/pairs.bin"
    with open(data_file, "wb") as f:
        for pt, ct in pairs:
            f.write(pt)
        for pt, ct in pairs:
            f.write(ct)
    print(f"[+] Wrote pairs to {data_file}")
    
    # Step 4: Run C cracker
    print("\n[*] Running C brute-force (this may take a minute)...")
    crack_bin = os.path.join(os.path.dirname(__file__), "crack")
    
    result = subprocess.run([crack_bin, data_file], capture_output=True, timeout=600)
    output = result.stdout.decode(errors='replace')
    stderr = result.stderr.decode(errors='replace')
    print(output)
    if stderr:
        print(f"[!] stderr: {stderr}")
    
    # Parse rk[2] from C output
    if "rk[2]:" in output:
        hex_line = output.split("rk[2]:")[1].strip().split("\n")[0].strip()
        rk2 = bytes.fromhex(hex_line)
        print(f"[+] rk[2] recovered: {rk2.hex()}")
    else:
        # Try from binary stdout
        if len(result.stdout) >= 16:
            rk2 = result.stdout[:16]
            print(f"[+] rk[2] recovered from binary: {rk2.hex()}")
        else:
            print("[-] Failed to recover rk[2]")
            return
    
    # Step 5: Derive master key
    master_key = rk2_to_master_key(rk2)
    print(f"[+] Master key: {master_key.hex()}")
    
    # Step 6: Verify key
    test_pt = pairs[0][0]
    test_ct = pairs[0][1]
    rk = key_expansion(master_key)
    computed_ct_block = encrypt_block(test_pt, rk)
    
    if computed_ct_block == test_ct[:16]:
        print("[+] Key verified!")
    else:
        print("[-] Key verification failed!")
        print(f"    Expected: {test_ct[:16].hex()}")
        print(f"    Got:      {computed_ct_block.hex()}")
        return
    
    # Step 7: Encrypt winning state
    win_st = winning_state()
    print(f"[+] Winning state: {win_st.hex()}")
    
    full_ct = encrypt(win_st, master_key)
    print(f"[+] Winning ciphertext: {full_ct.hex()}")
    
    # Step 8: Submit to /api/load
    r = requests.post(f"{TARGET}/api/load", json={
        "session_id": sid, "ciphertext": full_ct.hex()
    })
    data = r.json()
    print(f"[*] Load response: {data}")
    
    if data.get("win") and "flag" in data:
        print(f"\n[+] FLAG: {data['flag']}")
    elif data.get("ok"):
        print(f"\n[-] State valid but not winning. Debug...")
    else:
        print(f"\n[-] Error: {data.get('error')}")

if __name__ == "__main__":
    main()
