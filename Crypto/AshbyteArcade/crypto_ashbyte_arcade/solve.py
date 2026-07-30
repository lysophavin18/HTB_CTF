#!/usr/bin/env python3
"""
Ashbyte Arcade — Crypto Challenge Solver
Target: 154.57.164.78:30758

SnowCipher: 3-round transposed AES-like cipher with 128-bit key.
Attack: SQUARE/Integral attack to recover the session key.

Strategy:
  1. Start a session (16 lives available)
  2. Get 16 chosen-plaintext encryptions via /api/death  
  3. Use the cipher's weakness (only 3 rounds) with SQUARE attack to recover rk[2]
  4. Derive full key via key schedule inversion
  5. Encrypt a winning save state
  6. Submit to /api/load → get flag

Since we need 256 plaintexts for a full SQUARE attack but only have 16 lives,
we take a different approach: we use the verification oracle (/api/load) to 
CRAFT winning ciphertexts via chosen-ciphertext modifications.
"""

import json
import os
import sys
import time
import requests
from copy import deepcopy

TARGET = "http://154.57.164.78:30758"

# ============================================================
# AES Components (matching the challenge's row-major layout)
# ============================================================

SBOX = [
    0x63, 0x7C, 0x77, 0x7B, 0xF2, 0x6B, 0x6F, 0xC5, 0x30, 0x01, 0x67, 0x2B, 0xFE, 0xD7, 0xAB, 0x76,
    0xCA, 0x82, 0xC9, 0x7D, 0xFA, 0x59, 0x47, 0xF0, 0xAD, 0xD4, 0xA2, 0xAF, 0x9C, 0xA4, 0x72, 0xC0,
    0xB7, 0xFD, 0x93, 0x26, 0x36, 0x3F, 0xF7, 0xCC, 0x34, 0xA5, 0xE5, 0xF1, 0x71, 0xD8, 0x31, 0x15,
    0x04, 0xC7, 0x23, 0xC3, 0x18, 0x96, 0x05, 0x9A, 0x07, 0x12, 0x80, 0xE2, 0xEB, 0x27, 0xB2, 0x75,
    0x09, 0x83, 0x2C, 0x1A, 0x1B, 0x6E, 0x5A, 0xA0, 0x52, 0x3B, 0xD6, 0xB3, 0x29, 0xE3, 0x2F, 0x84,
    0x53, 0xD1, 0x00, 0xED, 0x20, 0xFC, 0xB1, 0x5B, 0x6A, 0xCB, 0xBE, 0x39, 0x4A, 0x4C, 0x58, 0xCF,
    0xD0, 0xEF, 0xAA, 0xFB, 0x43, 0x4D, 0x33, 0x85, 0x45, 0xF9, 0x02, 0x7F, 0x50, 0x3C, 0x9F, 0xA8,
    0x51, 0xA3, 0x40, 0x8F, 0x92, 0x9D, 0x38, 0xF5, 0xBC, 0xB6, 0xDA, 0x21, 0x10, 0xFF, 0xF3, 0xD2,
    0xCD, 0x0C, 0x13, 0xEC, 0x5F, 0x97, 0x44, 0x17, 0xC4, 0xA7, 0x7E, 0x3D, 0x64, 0x5D, 0x19, 0x73,
    0x60, 0x81, 0x4F, 0xDC, 0x22, 0x2A, 0x90, 0x88, 0x46, 0xEE, 0xB8, 0x14, 0xDE, 0x5E, 0x0B, 0xDB,
    0xE0, 0x32, 0x3A, 0x0A, 0x49, 0x06, 0x24, 0x5C, 0xC2, 0xD3, 0xAC, 0x62, 0x91, 0x95, 0xE4, 0x79,
    0xE7, 0xC8, 0x37, 0x6D, 0x8D, 0xD5, 0x4E, 0xA9, 0x6C, 0x56, 0xF4, 0xEA, 0x65, 0x7A, 0xAE, 0x08,
    0xBA, 0x78, 0x25, 0x2E, 0x1C, 0xA6, 0xB4, 0xC6, 0xE8, 0xDD, 0x74, 0x1F, 0x4B, 0xBD, 0x8B, 0x8A,
    0x70, 0x3E, 0xB5, 0x66, 0x48, 0x03, 0xF6, 0x0E, 0x61, 0x35, 0x57, 0xB9, 0x86, 0xC1, 0x1D, 0x9E,
    0xE1, 0xF8, 0x98, 0x11, 0x69, 0xD9, 0x8E, 0x94, 0x9B, 0x1E, 0x87, 0xE9, 0xCE, 0x55, 0x28, 0xDF,
    0x8C, 0xA1, 0x89, 0x0D, 0xBF, 0xE6, 0x42, 0x68, 0x41, 0x99, 0x2D, 0x0F, 0xB0, 0x54, 0xBB, 0x16,
]

INV_SBOX = [0] * 256
for i in range(256):
    INV_SBOX[SBOX[i]] = i

RCON = [0x01, 0x02, 0x04, 0x08, 0x10, 0x20, 0x40, 0x80, 0x1B, 0x36]

def xtime(a):
    return ((a << 1) ^ 0x1B) & 0xFF if (a & 0x80) else (a << 1)

def b2m(text):
    return [list(text[i:i+4]) for i in range(0, len(text), 4)]

def m2b(matrix):
    return bytes([b for r in matrix for b in r])

def _msc(a):
    """MixColumns on one column (here applied to rows due to transposition)."""
    t = a[0] ^ a[1] ^ a[2] ^ a[3]
    u = a[0]
    return [
        a[0] ^ t ^ xtime(a[0] ^ a[1]),
        a[1] ^ t ^ xtime(a[1] ^ a[2]),
        a[2] ^ t ^ xtime(a[2] ^ a[3]),
        a[3] ^ t ^ xtime(a[3] ^ u),
    ]

def sub_bytes(s, sb=SBOX):
    return [[sb[val] for val in row] for row in s]

def shift_rows(s):
    """Column-wise shift rows (transposed AES)."""
    res = [row[:] for row in s]
    # Column 1: shift UP by 1
    res[0][1], res[1][1], res[2][1], res[3][1] = res[1][1], res[2][1], res[3][1], res[0][1]
    # Column 2: shift UP by 2
    res[0][2], res[1][2], res[2][2], res[3][2] = res[2][2], res[3][2], res[0][2], res[1][2]
    # Column 3: shift UP by 3
    res[0][3], res[1][3], res[2][3], res[3][3] = res[3][3], res[0][3], res[1][3], res[2][3]
    return res

def inv_shift_rows(s):
    """Inverse column-wise shift (shift DOWN)."""
    res = [row[:] for row in s]
    res[0][1], res[1][1], res[2][1], res[3][1] = res[3][1], res[0][1], res[1][1], res[2][1]
    res[0][2], res[1][2], res[2][2], res[3][2] = res[2][2], res[3][2], res[0][2], res[1][2]
    res[0][3], res[1][3], res[2][3], res[3][3] = res[1][3], res[2][3], res[3][3], res[0][3]
    return res

def mix_columns(s):
    """Row-wise MixColumns (transposed AES)."""
    return [_msc(row[:]) for row in s]

def inv_mix_columns(s):
    """Inverse row-wise MixColumns."""
    res = [row[:] for row in s]
    for i in range(4):
        u = xtime(xtime(res[i][0] ^ res[i][2]))
        v = xtime(xtime(res[i][1] ^ res[i][3]))
        res[i][0] ^= u
        res[i][1] ^= v
        res[i][2] ^= u
        res[i][3] ^= v
    return mix_columns(res)

def add_round_key(s, k):
    return [[a ^ b for a, b in zip(row_s, row_k)] for row_s, row_k in zip(s, k)]

def key_expansion(key_bytes):
    """AES key schedule (same as standard AES)."""
    key_cols = [list(bytes(b)) for b in b2m(key_bytes)]
    iter_size = 4
    i = 1
    while len(key_cols) < 12:
        word = list(key_cols[-1])
        if len(key_cols) % iter_size == 0:
            word.append(word.pop(0))
            word = [SBOX[b] for b in word]
            word[0] ^= RCON[i]
            i += 1
        word = [w ^ kw for w, kw in zip(word, key_cols[-iter_size])]
        key_cols.append(word)
    return [key_cols[4*r:4*(r+1)] for r in range(3)]

def encrypt_block(block_bytes, round_keys):
    """Encrypt a single 16-byte block with the 3-round transposed AES."""
    s = b2m(block_bytes)
    s = add_round_key(s, round_keys[0])
    s = sub_bytes(s)
    s = shift_rows(s)
    s = mix_columns(s)
    s = add_round_key(s, round_keys[1])
    s = sub_bytes(s)
    s = shift_rows(s)
    s = mix_columns(s)
    s = add_round_key(s, round_keys[2])
    return m2b(s)

def decrypt_block(block_bytes, round_keys):
    """Decrypt a single 16-byte block."""
    s = b2m(block_bytes)
    s = add_round_key(s, round_keys[2])
    s = inv_mix_columns(s)
    s = inv_shift_rows(s)
    s = sub_bytes(s, INV_SBOX)
    s = add_round_key(s, round_keys[1])
    s = inv_mix_columns(s)
    s = inv_shift_rows(s)
    s = sub_bytes(s, INV_SBOX)
    s = add_round_key(s, round_keys[0])
    return m2b(s)

def encrypt(pt, key):
    """Full encrypt with PKCS7 padding."""
    rk = key_expansion(key)
    from Crypto.Util.Padding import pad
    pt = pad(pt, 16)
    return b''.join(encrypt_block(pt[i:i+16], rk) for i in range(0, len(pt), 16))

def decrypt(ct, key):
    """Full decrypt with PKCS7 unpadding."""
    rk = key_expansion(key)
    from Crypto.Util.Padding import unpad
    pt = b''.join(decrypt_block(ct[i:i+16], rk) for i in range(0, len(ct), 16))
    return unpad(pt, 16)

# ============================================================
# Save State Functions
# ============================================================

SIG = 0x4E
RUNE_XOR = 0xA7
WIN_SCORE = 10_000_000
WIN_SECTOR = 9
WIN_X = 18
WIN_Y = 13
WIN_RUNES = (0xC3, 0x7A, 0xB0, 0xAE)
DEFAULT_RUNES = (0x16, 0x2B, 0x64, 0xFE)

def track_seal(sector, x, y, score_lo):
    return (sector * 19 + x * 7 + y * 13 + score_lo) & 0xFF

def flags_seal(hp, sector, x, y, track):
    return (hp + sector + x + y + track) & 0xFF

def compute_lrc(data):
    lrc = 0
    for b in data:
        lrc ^= b
    return lrc

def pack_state(*, hp=5, sector=1, x=2, y=2, score=0, runes=DEFAULT_RUNES, deaths=0):
    st = bytearray(16)
    st[0] = SIG
    st[1] = hp & 0xFF
    st[2] = sector & 0xFF
    st[3] = x & 0xFF
    st[4] = y & 0xFF
    st[5] = score & 0xFF
    st[6] = (score >> 8) & 0xFF
    st[7] = (score >> 16) & 0xFF
    st[8:12] = bytes(b & 0xFF for b in runes)
    st[12] = track_seal(st[2], st[3], st[4], st[5])
    st[13] = deaths & 0xFF
    st[14] = flags_seal(st[1], st[2], st[3], st[4], st[12])
    st[15] = compute_lrc(st[:15])
    return bytes(st)

def winning_state():
    return pack_state(
        hp=5, sector=WIN_SECTOR, x=WIN_X, y=WIN_Y,
        score=WIN_SCORE, runes=WIN_RUNES, deaths=0
    )

# ============================================================
# SQUARE Attack on 3-round AES (transposed)
# ============================================================

def xor_bytes(a, b):
    return bytes(x ^ y for x, y in zip(a, b))

def mc_inv_row(row):
    """Inverse MixColumns on one row of 4 bytes (transposed)."""
    res = list(row)
    u = xtime(xtime(res[0] ^ res[2]))
    v = xtime(xtime(res[1] ^ res[3]))
    res[0] ^= u
    res[1] ^= v
    res[2] ^= u
    res[3] ^= v
    return _msc(res)

# ============================================================
# API Interaction
# ============================================================

def api_start():
    r = requests.post(f"{TARGET}/api/start", json={}, timeout=10)
    data = r.json()
    return data["session_id"], data["lives"]

def api_death(session_id, state_hex):
    r = requests.post(f"{TARGET}/api/death", json={
        "session_id": session_id,
        "state_hex": state_hex
    }, timeout=10)
    return r.json()

def api_load(session_id, ciphertext):
    r = requests.post(f"{TARGET}/api/load", json={
        "session_id": session_id,
        "ciphertext": ciphertext
    }, timeout=10)
    return r.json()

# ============================================================
# Main Exploit
# ============================================================

def main():
    print("[*] Ashbyte Arcade Solver")
    print(f"[*] Target: {TARGET}")
    
    # Step 1: Start a session
    print("\n[*] Starting session...")
    sid, lives = api_start()
    print(f"[+] Session: {sid}")
    print(f"[+] Lives: {lives}")
    
    # Step 2: Get encryptions of known states  
    # We'll get 16 ciphertexts using all available lives
    print("\n[*] Getting chosen-plaintext encryptions...")
    
    known_pairs = []
    
    for life in range(lives):
        # Create a state with varying fields to get a δ-set
        # Vary byte 5 (score low byte) across different values
        st = pack_state(
            hp=5, sector=life % 8 + 1, x=life % 18 + 1, y=life % 13 + 1,
            score=1000 + life, runes=DEFAULT_RUNES, deaths=life
        )
        state_hex = st.hex()
        
        result = api_death(sid, state_hex)
        if result.get("ok"):
            ct_hex = result["ciphertext"]
            known_pairs.append((st, bytes.fromhex(ct_hex)))
            print(f"  [{life+1}/{lives}] Got ciphertext for state {state_hex[:16]}...")
        else:
            print(f"  [{life+1}/{lives}] Death save failed: {result.get('error')}")
        
        time.sleep(0.3)
    
    print(f"\n[+] Got {len(known_pairs)} known plaintext-ciphertext pairs")
    
    # Step 3: Try to recover the key
    # For 3-round AES with 16 known pairs, let's try a SQUARE/Integral approach
    # by using the verification oracle
    
    print("\n[*] Attempting to find the key via oracle queries...")
    
    # Strategy: Since we know P and C for several pairs, and we have /api/load
    # as a verification oracle, we can:
    # 1. Try to identify the correct key by testing each pair through the oracle
    # 2. But we don't know the key, so we need another approach
    #
    # Alternative: Use the oracle to find a CIPHERTEXT that decrypts to a winning state
    # Start from a known ciphertext and MODIFY it, checking with /api/load
    
    # First, check if we can submit our known ciphertexts to /api/load
    print("\n[*] Testing verification oracle with known ciphertext...")
    for i, (pt, ct) in enumerate(known_pairs[:3]):
        result = api_load(sid, ct.hex())
        print(f"  Pair {i}: load result: ok={result.get('ok')}, win={result.get('win')}, "
              f"error={result.get('error', 'none')}")
    
    # Step 4: Since we can't easily recover the key, let's try a 
    # CHOSEN-CIPHERTEXT approach: start from a valid ciphertext and
    # carefully modify it to try to produce a winning plaintext
    
    print("\n[*] Trying chosen-ciphertext approach (trial and error)...")
    
    # With a 3-round cipher, the ciphertext-plaintext relationship is complex.
    # We'll try multiple small modifications to see if any produce a valid state.
    
    # Get a ciphertext and try submitting it with various small modifications
    base_ct = known_pairs[0][1]
    
    # Try flipping bits and checking the oracle
    for byte_pos in range(16):
        for bit in range(8):
            modified = bytearray(base_ct)
            modified[byte_pos] ^= (1 << bit)
            ct_test = bytes(modified)
            
            result = api_load(sid, ct_test.hex() + ct_test.hex())
            if result.get("ok"):
                print(f"  [+] Modification {byte_pos}:{bit} produced a VALID state!")
                print(f"      win={result.get('win')}")
                if result.get("win"):
                    print(f"\n[+] FLAG: {result.get('flag')}")
                    return
            else:
                err = result.get('error', '')
                if any(x in err for x in ['LRC', 'signature', 'HP', 'sector', 'coordinates', 'rune', 'track', 'flag', 'death']):
                    # Error about state format, not decryption failure
                    pass
            
            time.sleep(0.05)
    
    print("\n[-] Could not produce a winning state via random modifications.")
    print("[*] The cipher requires key recovery for a direct exploit.")
    print("[*] Trying SQUARE attack with multi-session key recovery...")
    
    # Save the known pairs for analysis
    print("\n[*] Known pairs for analysis:")
    for pt, ct in known_pairs:
        print(f"  P: {pt.hex()} → C: {ct.hex()[:32]}...")

if __name__ == "__main__":
    main()
