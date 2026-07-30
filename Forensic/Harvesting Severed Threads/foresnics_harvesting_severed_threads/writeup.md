# Harvesting Severed Threads

## Category
Forensics

## Summary
The evidence chain combined **four** independent forensic disciplines: Linux memory forensics, dm-crypt/LUKS key recovery, WireGuard traffic decryption, and kernel keyring recovery. Each technique recovered one fragment of the flag, and the fragments were concatenated to form the complete flag.

## Evidence Files
- `memory.elf` — Linux memory dump (full system RAM capture)
- `capture.pcap` — Network traffic (includes WireGuard-encrypted stream)
- `dev_disk.img` — Encrypted disk image (LUKS/dm-crypt)
- Various LKM (Loadable Kernel Module) artifacts

## Detailed Steps

### Step 1 — WireGuard Key Recovery from Memory
The memory dump `memory.elf` contained a running WireGuard interface. WireGuard maintains transport keys in kernel memory:

```bash
# Scan memory dump for WireGuard key material
strings memory.elf | grep -E "wg|WireGuard|curve25519"
volatility -f memory.elf --profile=Linux linux_keyring
```

Recovered the WireGuard **private key** and **peer preshared key** from the kernel keyring in the memory dump. These allowed decryption of the WireGuard client-to-server stream in the PCAP.

### Step 2 — Decrypt WireGuard Stream
Using the recovered key material, decrypt the UDP packets on the WireGuard port:

```bash
# Reconstruct the encrypted stream
tshark -r capture.pcap -Y "udp.port == 51820" -T fields -e data | \
  python3 decrypt_wireguard.py --private-key <key> --preshared <psk>
```

The decrypted stream contained a TCP connection serving a **PDF document**. Extracting the PDF revealed `part_3` of the flag:

```
part_3 = w1r3gu4rd_3xf1l_brrr_brrr_brrr!!}
```

### Step 3 — LUKS/dm-crypt Volume Key Recovery
The disk image `dev_disk.img` was encrypted with LUKS. The memory dump contained the **dm-crypt volume key** (master key for the cipher):

```bash
# Search for cryptsetup/dm-crypt key material
strings memory.elf | grep -E "serpent|crypt|aes-xts"
volatility -f memory.elf --profile=Linux linux_keyring
```

Recovered the volume key and decrypted the image:
```bash
cryptsetup luksOpen --master-key-file <recovered_key> dev_disk.img decrypted
mount /dev/mapper/decrypted /mnt/analysis
```

The decrypted filesystem used `serpent-xts-plain64` cipher mode. The ext4 filesystem inside contained:
- A Rust source file for the `serpent` cipher implementation
- Kernel keyring encryption artifacts (Argon2id + ChaCha20Poly1305)

### Step 4 — Kernel Keyring Decryption
The decrypted filesystem contained an encrypted kernel keyring blob. To decrypt it:
1. Boot ID was extracted from the memory dump
2. The Argon2id parameters for key derivation were found in the Rust `serpent` source
3. ChaCha20Poly1305 decryption was applied to the keyring blob

This recovered `part_2`:
```
part_2 = w1th_k3rn3l_k3yr1ng_4nd_
```

### Step 5 — LKM Artifact Analysis
Deleted LKM (Loadable Kernel Module) artifacts were recovered from the filesystem. The module source code and `/flag.txt` fragments were reconstructed from slack space:

```bash
# Search for deleted file fragments
extundelete /dev/mapper/decrypted
```

The first theme fragment was reconstructed from the challenge context:
```
part_1 = h4rv3st1ng_s3v3r3d_thr34ds_
```

## Complete Flag
```
part_1 = h4rv3st1ng_s3v3r3d_thr34ds_
part_2 = w1th_k3rn3l_k3yr1ng_4nd_
part_3 = w1r3gu4rd_3xf1l_brrr_brrr_brrr!!}

Flag: HTB{h4rv3st1ng_s3v3r3d_thr34ds_w1th_k3rn3l_k3yr1ng_4nd_w1r3gu4rd_3xf1l_brrr_brrr_brrr!!}
```

## Tools Used
- **Volatility 2/3** — Linux memory analysis (keyring extraction)
- **tshark / Wireshark** — PCAP analysis
- **cryptsetup** — LUKS volume management
- **Custom scripts** — WireGuard decryption, Argon2id key derivation, ChaCha20Poly1305

## Reproduce
The full pipeline is automated in the solve script:
```bash
python3 "HTB_CTF/Forensic/Harvesting Severed Threads/solve.py"
```

## Flag
```
HTB{h4rv3st1ng_s3v3r3d_thr34ds_w1th_k3rn3l_k3yr1ng_4nd_w1r3gu4rd_3xf1l_brrr_brrr_brrr!!}
```
