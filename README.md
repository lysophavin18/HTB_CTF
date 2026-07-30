# Cyber Apocalypse CTF 2026: The Salt Crown  by HackTheBox

> A curated collection of challenge solutions, writeups, and exploits from **HackTheBox's Cyber Apocalypse CTF 2026: The Salt Crown**.

---

## Event Overview

- **CTF:** Cyber Apocalypse CTF 2026: The Salt Crown
- **Organizer:** HackTheBox
- **Themes:** Crownspire, Stormbound Coalition, Eastreach, Ash-Vault, Salt Crown universe
- **Flag format:** `HTB{...}` / 
- **Author: SOPHAVIN** 
---

## Challenge Inventory by Category

### 🤖 AI
| Challenge | Status | Technique |
|-----------|--------|-----------|
| Mement0 | Solved | Git history recovery, XOR base64 payload decoding |

### ☁️ Claude / Cloud
| Challenge | Status | Technique |
|-----------|--------|-----------|
| Bought Riot | Solved | DynamoDB scan, STS AssumeRole, KMS decrypt, S3 versioning |
| Wrong Stamp | Solved | CloudTrail forensics, incident timeline reconstruction |
| False Ferry | Solved | SSM parameter enumeration, STS role chaining, S3 manifest |

### 🔐 Crypto
| Challenge | Status | Technique |
|-----------|--------|-----------|
| Ancient Artifacts | Solved | Adler-32 reversal, CRC-32 GF(2) linear system, I/O blast |
| Ashbyte Arcade | Test flag | Local test environment |
| False Witness | Solved | Chosen-generator subgroup collapse, oracle bit extraction |
| Fractured Seal | Solved | Coppersmith partial-factor, damaged RSA PEM recovery |
| The Coin That Won't Land | Solved | Bell state quantum protocol, Z/X basis measurement |
| The Ashen Field | Solved | (solution in `/TheAshenField_solution/`) |

### 🔍 Forensic
| Challenge | Status | Technique |
|-----------|--------|-----------|
| The Compressed Truth | Solved | Windows registry 7-Zip history forensics |
| Deception Strategy | Solved | Discord DLL side-loading, RC4 decrypt, clipboard capture |
| Force Push | Solved | Git `fsck --unreachable`, force-push recovery |
| Harvesting Severed Threads | Solved | WireGuard key recovery, LUKS/dm-crypt, kernel keyring |
| Remnant | Partial (4/5) | AdaptixC2 beacon memory dump, PCAP analysis, 7z uncracked |
| The Ash-Binder Signature | Solved | PyInstaller extraction, AES-CBC+HMAC C2 decrypt |

### 🎮 GamePw
| Challenge | Status | Technique |
|-----------|--------|-----------|
| The Salt Crown | Solved | Godot 4 Wine DLL dumping, GDExtension reversing, AES-GCM reward |

### 🏭 ICS
| Challenge | Status | Technique |
|-----------|--------|-----------|
| (unnamed) | Solved | Telnet/Modbus exploitation, password cracking |

### 🧩 Misc
| Challenge | Status | Technique |
|-----------|--------|-----------|
| Ash-Vault Interlock | Solved | Modbus/TCP PLC manipulation, HMI ladder logic bypass |

### 📱 Mobile
| Challenge | Status | Technique |
|-----------|--------|-----------|
| SaltCrown | Solved | Godot Android, FNV-like hash reversal, brute-force choke sequence |
| Overstrike | Solved | SplitMix64 inversion, SHA256 keystream derivation |
| Proofmark | Solved | Custom VM bytecode, PRNG burn-in, certificate forging |

### 🕵️ OSINT
| Challenge | Status | Technique |
|-----------|--------|-----------|
| *(empty)* | — | — |

### 💥 PWN
| Challenge | Status | Technique |
|-----------|--------|-----------|
| RINg the Bell | Solved | Stack buffer overflow, ret2win |
| The Corroded Crown | Solved | Heap UAF, tcache poisoning, `__free_hook` → system |
| The Emptiness Machine | Solved | `scanf(%s)` into FILE objects, FSOP via `_IO_wfile_overflow` |
| The Hinge Whisper | Solved | Stack leak, shellcode on executable stack |
| Words from the Past | Solved | 5-byte RWX code, one-gadget brute force (pid&7) |
| Heavy is the Krown | Test flag | Local test environment |

### ⚙️ Reverse Engineering
| Challenge | Status | Technique |
|-----------|--------|-----------|
| Cinderbound | Solved | MicroPython `.mpy` bytecode, byte-wise XOR inversion |
| Ringtrue | Solved | Embedded neural network, piecewise-linear equation solving |
| First Mark | Solved | RISC-V custom instructions, GF(2^8) multiply, brute-force |
| Cinder Engine | Solved | AArch64 custom VM interpreter, SPN cipher, 32×32 binary matrix |
| CorpSyncAudit | Solved | Windows audit log shellcode reconstruction, API hash resolver |
| Secondhand | Solved | Middle-of-instruction jump, JIT transform inversion |

### 🛡️ Secure Coding
| Challenge | Status | Technique |
|-----------|--------|-----------|
| Hollow Courier | Solved | `ProxyFix(x_for=2)` + Caddy `trusted_proxies` bypass |
| Withered Registry | Solved | HMAC query-string omission, client-controlled house_id |

### 🌐 Web
| Challenge | Status | Technique |
|-----------|--------|-----------|
| Archonyx | Solved | CSRF + ZIP symlink overwrite + race condition |
| CrownSpire Bellworks | Solved | (Bellworks solver) |
| Gatery | Solved | Unsigned session cookie bypass (Elysia framework quirk) |
| Massagold | Solved | EJS unescaped output, Google Discovery JSONP CSP bypass |
| Provisioneds | Solved | Joomla `unserialize()` POP chain → PHP shell |
| Signetry | Partial | 5-vuln chain: empty JWT, Apache subrequest, XSS, Redis shard, DL4J RCE |

---

## Statistics

| Metric | Count |
|--------|-------|
| **Total challenges attempted** | 44 |
| **Fully solved** | 39 |
| **Partially solved** | 2 (Remnant, Signetry) |
| **Test flag only** | 2 (Ashbyte Arcade, Heavy is the Krown) |
| **Empty categories** | 1 (OSINT) |

---

## Repository Structure

```
HTB_CTF/
├── <Category>/           # One folder per category (AI, Crypto, Web, ...)
│   └── <Challenge>/      # Named challenge folder
│       ├── writeup.md    # Solution writeup
│       ├── solve.py      # Solver / exploit script
│       ├── flag.txt      # Captured flag (may be test/real)
│       └── ...           # Challenge-specific files
├── TheCoinThatWontLand/  # Standalone quantum crypto challenge
├── TheCountingHouse/     # Standalone quantum crypto challenge
└── TheForgedSignet/      # Standalone quantum crypto challenge
```
# HTB_CTF
