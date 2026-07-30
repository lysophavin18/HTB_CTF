#!/usr/bin/env python3
"""
Master solver: recovers ALL 16 key bytes using 3 LRC-compensated δ-sets.
Key idea: vary two data bytes with same value so LRC stays constant!

δ-setA (6): vary byte 5 (score_lo) AND byte 13 (deaths), same val
  → state1 Row 0 active: Set A = K0[0,5,10,15]
  → state1 Row 2 active: Set C = K0[8,13,2,7]

δ-setB (6): vary byte 6 (score_mid) AND byte 13 (deaths), same val
  → state1 Row 2 active: Set C = K0[8,13,2,7] (redundant check)
  → state1 Row 3 active: Set B = K0[12,1,6,11]

δ-setC (4): vary byte 9 (rune B) from 0x2B, adjust byte 11 (rune D)
  → state1 Row 1 active: Set D = K0[4,9,14,3]
  → LRC varies (unavoidable but only 4 samples needed)
"""

import requests, time, subprocess, os, sys

TARGET = "http://154.57.164.78:30758"
DIR = os.path.dirname(__file__)

r = requests.post(f"{TARGET}/api/start", json={})
sid = r.json()["session_id"]
print(f"[+] Session: {sid}", flush=True)

def pack_st(**kw):
    st = bytearray(16)
    st[0] = kw.get('sig', 0x4E)
    st[1] = kw.get('hp', 5)
    st[2] = kw.get('sector', 1)
    st[3] = kw.get('x', 2)
    st[4] = kw.get('y', 2)
    st[5] = kw.get('score_lo', 0)
    st[6] = kw.get('score_mid', 0)
    st[7] = kw.get('score_hi', 0)
    st[8:12] = kw.get('runes', bytes([0x16, 0x2B, 0x64, 0xFE]))
    st[12] = (st[2]*19 + st[3]*7 + st[4]*13 + st[5]) & 0xFF
    st[13] = kw.get('deaths', 0)
    st[14] = (st[1] + st[2] + st[3] + st[4] + st[12]) & 0xFF
    lrc = 0; [lrc := lrc ^ b for b in st[:15]]; st[15] = lrc
    return bytes(st)

all_pts, all_cts = [], []

def ds(state):
    r = requests.post(f"{TARGET}/api/death", json={"session_id": sid, "state_hex": state.hex()})
    d = r.json()
    if d.get("ok"):
        all_pts.append(state)
        all_cts.append(bytes.fromhex(d["ciphertext"]))
        return True
    print(f"  ERROR: {d.get('error')}", flush=True)
    return False

# δ-set A: score_lo (byte5) = deaths (byte13) = val (LRC constant!)
print("[δ-set A] Varying bytes 5,13 (LRC const)...", flush=True)
for val in range(6):
    ds(pack_st(score_lo=val, deaths=val))
    print(f"  [{val+1}/6] OK", flush=True)
    time.sleep(0.1)

# δ-set B: score_mid (byte6) = deaths (byte13) = val (LRC constant!)
print("[δ-set B] Varying bytes 6,13 (LRC const)...", flush=True)
for val in range(6):
    ds(pack_st(score_mid=val, deaths=val))
    print(f"  [{val+1}/6] OK", flush=True)
    time.sleep(0.1)

# δ-set C: rune B (byte9) from 0x2B to 0x2B+3, adjust rune D (byte11)
print("[δ-set C] Varying bytes 9,11...", flush=True)
for val in range(4):
    rb = 0x2B + val
    rd = 0xA7 ^ 0x16 ^ rb ^ 0x64
    ds(pack_st(runes=bytes([0x16, rb, 0x64, rd])))
    print(f"  [{val+1}/4] OK", flush=True)
    time.sleep(0.1)

print(f"\n[+] Total: {len(all_pts)} saves", flush=True)

# Write data files
for name, start, count in [("dsetA", 0, 6), ("dsetB", 6, 6), ("dsetC", 12, 4)]:
    path = f"/tmp/{name}.bin"
    with open(path, "wb") as f:
        for i in range(start, start+count): f.write(all_pts[i])
        for i in range(start, start+count): f.write(all_cts[i])
    print(f"  {path}: {count} pairs", flush=True)

# Run all C crackers on the appropriate data
key = [None] * 16

# crack4 on dsetA → Set A = K0[0,5,10,15]
print("\n[*] crack4 on δ-set A (Set A)...", flush=True)
r = subprocess.run([os.path.join(DIR, "crack4"), "/tmp/dsetA.bin"], capture_output=True, timeout=600)
for line in r.stdout.decode().split('\n'):
    if 'Set A:' in line:
        p = line.split()
        key[0]=int(p[2].split('=')[1],16); key[5]=int(p[3].split('=')[1],16)
        key[10]=int(p[4].split('=')[1],16); key[15]=int(p[5].split('=')[1],16)

# crack4 on dsetB → Set B = K0[12,1,6,11]
print("[*] crack4 on δ-set B (Set B)...", flush=True)
r = subprocess.run([os.path.join(DIR, "crack4"), "/tmp/dsetB.bin"], capture_output=True, timeout=600)
for line in r.stdout.decode().split('\n'):
    if 'Set B:' in line:
        p = line.split()
        key[12]=int(p[2].split('=')[1],16); key[1]=int(p[3].split('=')[1],16)
        key[6]=int(p[4].split('=')[1],16); key[11]=int(p[5].split('=')[1],16)

# crack5 on dsetB → Set C = K0[8,13,2,7]
print("[*] crack5 on δ-set B (Set C)...", flush=True)
r = subprocess.run([os.path.join(DIR, "crack5"), "/tmp/dsetB.bin"], capture_output=True, timeout=600)
if r.returncode == 0 and len(r.stdout) >= 4:
    k = list(r.stdout[:4]); key[8]=k[0]; key[13]=k[1]; key[2]=k[2]; key[7]=k[3]

# crack6 on dsetC → Set D = K0[4,9,14,3]
print("[*] crack6 on δ-set C (Set D)...", flush=True)
r = subprocess.run([os.path.join(DIR, "crack6"), "/tmp/dsetC.bin"], capture_output=True, timeout=600)
if r.returncode == 0 and len(r.stdout) >= 4:
    k = list(r.stdout[:4]); key[4]=k[0]; key[9]=k[1]; key[14]=k[2]; key[3]=k[3]

known = [i for i, v in enumerate(key) if v is not None]
print(f"  Known: {known}", flush=True)

known = [i for i, v in enumerate(key) if v is not None]
print(f"  Known: {known}", flush=True)

if None in key:
    print(f"\n[-] Missing: {[i for i,v in enumerate(key) if v is None]}", flush=True)
    print(f"  Partial: {''.join(f'{v:02x}' if v else '??' for v in key)}", flush=True)
else:
    mk = bytes(key)
    print(f"\n[+] Full key: {mk.hex()}", flush=True)
    
    from crypto import SnowCipher
    cipher = SnowCipher(mk)
    computed = cipher.encrypt_block(all_pts[0])
    
    if computed == all_cts[0]:
        print("[+] KEY VERIFIED!", flush=True)
        
        from Crypto.Util.Padding import pad
        win = bytearray(16)
        win[0]=0x4E; win[1]=5; win[2]=9; win[3]=18; win[4]=13
        s=10_000_000
        win[5]=s&0xFF; win[6]=(s>>8)&0xFF; win[7]=(s>>16)&0xFF
        win[8:12]=bytes([0xC3,0x7A,0xB0,0xAE])
        win[12]=(9*19+18*7+13*13+win[5])&0xFF; win[13]=0
        win[14]=(5+9+18+13+win[12])&0xFF
        l=0; [l:=l^b for b in win[:15]]; win[15]=l
        
        full = b''.join(cipher.encrypt_block(pad(bytes(win),16)[i:i+16]) for i in range(0,32,16))
        print(f"[+] Winning CT: {full.hex()}", flush=True)
        
        r = requests.post(f"{TARGET}/api/load", json={"session_id": sid, "ciphertext": full.hex()})
        data = r.json()
        print(f"[*] Response: {data}", flush=True)
        if data.get("win") and "flag" in data:
            print(f"\n🏁 FLAG: {data['flag']}", flush=True)
        else:
            print(f"[-] {data.get('error','?')}", flush=True)
    else:
        print(f"[-] Key mismatch!", flush=True)
