# The Salt Crown

## Category
GamePw / Reverse Engineering

## Summary
The game is a Godot 4 Windows build (`TheSaltCrown.exe`) with a protected native GDExtension DLL (`challenge_core.dll`). The DLL was packed with a **modified UPX** that standard unpackers cannot handle. By running the game under Wine and dumping the DLL from process memory after the UPX unpacker executed at runtime, the unpacked native code was recovered. Reversing the GDExtension exposed the `ChallengeCore` methods and native state machine. The matching GDScript bytecode extracted from the game's process memory revealed the in-game command sequence. Finally, reversing the reward renderer's SHA-256/HKDF/AES-GCM decryption produced the flag.

## Evidence Files
- `TheSaltCrown.exe` — Godot 4 Windows executable
- `the_salt_crown.pck` — Godot resource pack
- `challenge_core.dll` — UPX-modified GDExtension (protected)
- `challenge_core_unpacked.dll` — DLL dumped from Wine process memory

## Detailed Steps

### Step 1 — Runtime DLL Extraction
Standard UPX unpacking fails because the DLL's UPX headers have been modified (checksums altered, headers corrupted). Instead:

```bash
# Run the game under Wine
wine TheSaltCrown.exe &

# Find the process PID
winedbg --command "info proc"

# Dump the loaded DLL mapping from /proc/<pid>/mem
python3 dump_dll.py --pid $(pgrep -f TheSaltCrown) \
  --module challenge_core.dll \
  --output challenge_core_unpacked.dll
```

The `dump_dll.py` script reads `/proc/<pid>/maps` to find the DLL's base address and size, then copies the memory region from `/proc/<pid>/mem` and reconstructs a valid PE file.

### Step 2 — GDExtension Method Identification
Using `strings` and a disassembler on the unpacked DLL, locate the Godot method registration table:

| Method | RVA | Purpose |
|--------|-----|---------|
| `reset_session` | `0x4330` | Reset the game state to initial |
| `submit_event` | `0x45c0` | Submit a game event (opcode + data) |
| `get_public_state` | `0x3ea0` | Read current public game state |
| `render_reward_step` | `0x4320` | Render one step of reward decryption |

### Step 3 — Reverse the State Machine
`submit_event` at RVA `0x4750` accepts event opcodes that drive a state machine. The accepted opcodes are:

| Opcode | Action |
|--------|--------|
| `0x19a3` | Drain claimant timer/damage (counts down from 5000 to 0) |
| `0x2c71` | Unknown state transition |
| `0x0f42` | Unknown state transition |
| `0x63b8` | Unknown state transition |
| `0x51de` | Unknown state transition |
| `0x37a5` | Unknown state transition |
| `0x72c4` | Unknown state transition |

The authenticated native transcript is stored in the `SCTR` record at VA `0x18004dd00`:
```
19 2d 43 58 6e 81 b7
```

### Step 4 — Extract Godot Bytecode
Godot 4 uses a custom bytecode format for GDScript. The `the_salt_crown.pck` contains the compiled scripts. Using a Godot bytecode decompiler, extract the game logic:

The decompiled bytecode shows that entering the correct command sequence (determined by the native state machine) unlocks an in-game reward. The command string is:
```
SEVER(CASSIAN, CLAIM_OF_MAELOR)
```

### Step 5 — Reward Decryption
The reward is encrypted using an AES-GCM scheme:
1. The native transcript bytes (`0x19 0x2d 0x43 0x58 0x6e 0x81 0xb7`) form the input to **HKDF** with SHA-256
2. HKDF derives a 256-bit AES-GCM key
3. The key decrypts 1024 draw records (rendered reward text UI elements)
4. One of the draw records contains the flag text

```python
import hmac, hashlib
from Crypto.Cipher import AES

transcript = bytes([0x19, 0x2d, 0x43, 0x58, 0x6e, 0x81, 0xb7])
key = hkdf_sha256(transcript, salt=b"SALT_CROWN_REWARD", info=b"render", length=32)
cipher = AES.new(key, AES.MODE_GCM, nonce=recovered_nonce)
flag = cipher.decrypt_and_verify(encrypted_records, tag)
```

## Reproduce
```bash
python3 solve.py
```

Expected output includes the native transcript, derived key, and decrypted flag.

## Flag
```
HTB[wh03v3r_h0ld5_th3_cr0wn_s3t5_th3_rul35_f0r_th15_w0r1d]
```

## Key Techniques
- Wine runtime DLL dumping for modified-UPX packed binaries
- GDExtension reversing to extract native method table
- Godot bytecode extraction from `.pck` resource packs
- HKDF-SHA256 key derivation reversal
- AES-GCM decryption of in-game reward data
