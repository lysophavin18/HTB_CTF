# Force Push

## Category
Forensics

## Summary
The public branch looked clean, but the leaked repository still contained unreachable Git objects from a force-pushed commit. Normal history ends on a cleanup commit (`docs: creds come from CI secret store / local .env only`), and `.gitignore` was updated to ignore `.env` and `*.creds`, but the object database still contains the removed commit.

Running `git fsck --full --unreachable --no-reflogs` exposes a dangling commit that temporarily added `reliquary.creds` while debugging a manifest-push failure. Inspecting that unreachable commit recovers the production warden secret, which is the flag.

## Evidence
- Reachable branch head: `7ae3842 docs: creds come from CI secret store / local .env only`
- Unreachable commit: `3c8803d7146cd07c75325d6b555116200f2569ee`
- Commit subject: `temp: add reliquary.creds to debug 403 on manifest push (REVERT ME)`
- Commit author/date: `Doran Ash <d.ash@crownspire.valyssar>`, `Wed May 27 23:47:19 2026 +0000`
- Added file: `reliquary.creds`

## Steps
1. **Review reachable history.** The visible branch suggests the secret was removed and credential files were later ignored:
   ```bash
   git log --oneline --all --decorate --graph --max-count=5
   ```

2. **Enumerate unreachable objects.** Force-pushed commits can disappear from branch history while still remaining as loose or packed objects in a leaked repository:
   ```bash
   git fsck --full --unreachable --no-reflogs
   ```
   Relevant output:
   ```text
   unreachable commit 3c8803d7146cd07c75325d6b555116200f2569ee
   unreachable blob 12b14971d38c09ee73fed80613951dfdd3562291
   unreachable tree 1fe5a4a75df03ff80a3743b93b8df188ee48c06c
   ```

3. **Inspect the dangling commit.**
   ```bash
   git show 3c8803d7146cd07c75325d6b555116200f2569ee
   ```

4. **Recover the removed credential file.**
   ```bash
   git show 3c8803d7146cd07c75325d6b555116200f2569ee:reliquary.creds
   ```
   The file contains:
   ```text
   RELIQUARY_ENDPOINT=https://reliquary.crownspire.valyssar:9000
   RELIQUARY_BUCKET=crownspire-reliquary-prod
   AWS_ACCESS_KEY_ID=AKIACROWNSPIRE7WARD3N
   AWS_SECRET_ACCESS_KEY=HTB{...}
   WARDEN_SIGNING_KEY=astrael-relic-sigil-2f9c
   ```

## Reproduce
```bash
cd "/home/kali/Documents/CNCC-2026/HTB_CTF/Forensic/Forece Push/crownspire-deploy"
python3 -m py_compile solve.py
python3 solve.py
```

## Flag
`HTB{th3_r3l1qu4ry_n3v3r_f0rg3ts}`
