#!/usr/bin/env python3
"""
Ancient Artifacts — Adler-32 / CRC-32 archive challenge.

Protocol (server.py):
  1. Server samples secret num, h = adler32(str(num)).
  2. Client sends your_salt (>=128 bits); server returns my_salt and
     salted = adler32(str(my_salt)+str(num)+str(your_salt)).
  3. Client submits distinct integers n with adler32(str(n)) == h.
  4. After Stop: require
        crc32(''.join(str(n) for n in nums)) == h
        xor_i crc32(str(n_i)) == h
     then flag is printed.

Attack:
  A. Peel Adler-32 over known prefix/suffix to recover h (digit preimage
     of the mid-state transition uniquely pins the true length).
  B. Enumerate many fixed-length decimal preimages of h under Adler-32.
  C. Pack them into k same-length choice-pairs (A_i, B_i). CRC is affine
     over GF(2) in the choice bits for fixed block lengths, as is the XOR
     of per-block CRCs. Solve the 64-bit linear system so both CRC
     conditions equal h simultaneously.
"""

from __future__ import annotations

import argparse
import random
import socket
import time
import zlib
from collections import defaultdict

MOD = 65521


# ---------------------------------------------------------------------------
# Adler helpers
# ---------------------------------------------------------------------------

def split_adler(adler: int) -> tuple[int, int]:
    return adler & 0xFFFF, (adler >> 16) & 0xFFFF


def adler_remove_suffix(adler: int, suffix: bytes) -> int:
    a, b = split_adler(adler)
    for c in reversed(suffix):
        b = (b - a) % MOD
        a = (a - c) % MOD
    return (a & 0xFFFF) | ((b & 0xFFFF) << 16)


def apply_adler(*nums: int) -> int:
    return zlib.adler32("".join(str(n) for n in nums).encode()) & 0xFFFFFFFF


def apply_crc(*nums: int) -> int:
    return zlib.crc32("".join(str(n) for n in nums).encode()) & 0xFFFFFFFF


# ---------------------------------------------------------------------------
# Recover h from (my_salt, your_salt, salted)
# ---------------------------------------------------------------------------

def recover_h(my_salt: int, your_salt: int, salted: int) -> tuple[int, int]:
    """
    Return (h, L) where h = adler32(str(num)) and L = len(str(num)).
    Peels the known suffix, then finds the unique feasible digit length
    whose state-transition preimage exists under the known prefix state.
    """
    P = str(my_salt).encode()
    S = str(your_salt).encode()
    adler_px = adler_remove_suffix(salted & 0xFFFFFFFF, S)
    a_p, b_p = split_adler(zlib.adler32(P) & 0xFFFFFFFF)
    a_px, b_px = split_adler(adler_px)

    # Prefer likely 128-bit decimal lengths first
    lengths = list(range(38, 40)) + list(range(1, 38)) + list(range(40, 45))
    for L in lengths:
        Sa0 = (a_px - a_p) % MOD
        lo, hi = 48 * L, 57 * L
        if not any(lo <= Sa0 + k * MOD <= hi for k in range((hi // MOD) + 3)):
            continue
        path = _digit_preimage_from_state(a_p, b_p, a_px, b_px, L)
        if path is not None:
            h = zlib.adler32(path) & 0xFFFFFFFF
            return h, L
    raise RuntimeError("failed to recover h from salted adler")


def _digit_preimage_from_state(
    a0: int, b0: int, a1: int, b1: int, L: int, tries: int = 200_000
) -> bytes | None:
    """Random prefix + solve last 2 digits for Adler state transition."""
    Sa0 = (a1 - a0) % MOD
    Sb0 = (b1 - b0 - L * a0) % MOD
    lo, hi = 48 * L, 57 * L
    W = L * (L + 1) // 2
    wlo, whi = 48 * W, 57 * W
    sas = [Sa0 + k * MOD for k in range((hi // MOD) + 3) if lo <= Sa0 + k * MOD <= hi]
    sbs = [Sb0 + m * MOD for m in range((whi // MOD) + 3) if wlo <= Sb0 + m * MOD <= whi]
    if not sas or not sbs or L < 2:
        return None
    for _ in range(tries):
        Sa, Sb = random.choice(sas), random.choice(sbs)
        cs = [48 + random.randint(1, 9)] + [
            48 + random.randint(0, 9) for _ in range(L - 3)
        ]
        while len(cs) < L - 2:
            cs.append(48 + random.randint(0, 9))
        cs = cs[: L - 2]
        ps = sum(cs)
        pw = sum((L - i) * cs[i] for i in range(L - 2))
        rs, rw = Sa - ps, Sb - pw
        ca, cb = rw - rs, 2 * rs - rw
        if 48 <= ca <= 57 and 48 <= cb <= 57:
            out = bytes(cs + [ca, cb])
            a, b = a0, b0
            for c in out:
                a = (a + c) % MOD
                b = (b + a) % MOD
            if (a, b) == (a1, b1):
                return out
    return None


# ---------------------------------------------------------------------------
# Adler-32 decimal preimages of target h (fixed length L)
# ---------------------------------------------------------------------------

def _enum_half(length: int, weights: list[int], first_nonzero: bool, per_key: int = 4):
    out: dict[tuple[int, int], list[tuple[int, ...]]] = defaultdict(list)
    digs = [0] * length

    def rec(i: int, s: int, w: int) -> None:
        if i == length:
            if len(out[(s, w)]) < per_key:
                out[(s, w)].append(tuple(digs))
            return
        lo = 1 if (i == 0 and first_nonzero) else 0
        for d in range(lo, 10):
            digs[i] = d
            rec(i + 1, s + d, w + weights[i] * d)

    rec(0, 0, 0)
    return out


def make_adler_collisions(h: int, L: int, need: int, max_att: int = 800_000) -> list[int]:
    """Many distinct L-digit ints n with adler32(str(n)) == h."""
    h &= 0xFFFFFFFF
    ta, tb = split_adler(h)
    Sa0, Sb0 = (ta - 1) % MOD, (tb - L) % MOD
    lo, hi = 48 * L, 57 * L
    W = L * (L + 1) // 2
    wlo, whi = 48 * W, 57 * W
    targets = [
        (Sa0 + k * MOD, Sb0 + m * MOD)
        for k in range((hi // MOD) + 3)
        if lo <= Sa0 + k * MOD <= hi
        for m in range((whi // MOD) + 3)
        if wlo <= Sb0 + m * MOD <= whi
    ]
    if not targets:
        raise RuntimeError(f"no adler targets for L={L}, h={h:#x}")

    pre_n = suf_n = 5
    mid_n = L - 10
    if mid_n < 0:
        raise RuntimeError("L too small")

    Pmap = _enum_half(pre_n, [L - i for i in range(pre_n)], True)
    Smap = _enum_half(suf_n, [L - i for i in range(L - suf_n, L)], False)
    mid_w = [L - i for i in range(pre_n, L - suf_n)]
    pre_keys = list(Pmap.keys())

    res: list[int] = []
    seen: set[int] = set()
    att = 0
    while len(res) < need and att < max_att:
        att += 1
        Sa, Sb = random.choice(targets)
        D, WD = Sa - 48 * L, Sb - 48 * W
        mid = tuple(random.randint(0, 9) for _ in range(mid_n))
        ms = sum(mid)
        mw = sum(mid_w[i] * mid[i] for i in range(mid_n))
        ns, nw = D - ms, WD - mw
        for _ in range(100):
            ps, pw = random.choice(pre_keys)
            sds = Smap.get((ns - ps, nw - pw))
            if not sds:
                continue
            pd = random.choice(Pmap[(ps, pw)])
            sd = random.choice(sds)
            digs = pd + mid + sd
            if digs[0] == 0:
                continue
            sstr = "".join(map(str, digs))
            if (zlib.adler32(sstr.encode()) & 0xFFFFFFFF) != h:
                continue
            n = int(sstr)
            if n in seen:
                continue
            seen.add(n)
            res.append(n)
            if len(res) >= need:
                break
    if len(res) < need:
        raise RuntimeError(f"only found {len(res)}/{need} adler collisions")
    return res


# ---------------------------------------------------------------------------
# GF(2) linear algebra: fixed-length block choices → both CRC conditions
# ---------------------------------------------------------------------------

def gf2_solve(columns: list[int], target: int, nvars: int) -> list[int] | None:
    """Solve sum_i x_i * columns[i] = target over GF(2). columns are bitmasks."""
    bitwidth = 64
    rows = []
    for bit in range(bitwidth):
        row_vars = 0
        for j in range(nvars):
            if (columns[j] >> bit) & 1:
                row_vars |= 1 << j
        rows.append([row_vars, (target >> bit) & 1])

    row_used = [False] * len(rows)
    var_pivot: dict[int, int] = {}
    for col in range(nvars):
        piv = None
        for i, used in enumerate(row_used):
            if not used and ((rows[i][0] >> col) & 1):
                piv = i
                break
        if piv is None:
            continue
        row_used[piv] = True
        var_pivot[col] = piv
        for i in range(len(rows)):
            if i != piv and ((rows[i][0] >> col) & 1):
                rows[i][0] ^= rows[piv][0]
                rows[i][1] ^= rows[piv][1]

    for rv, rhs in rows:
        if rv == 0 and rhs != 0:
            return None

    x = [0] * nvars
    for col, piv in sorted(var_pivot.items(), reverse=True):
        s = rows[piv][1]
        vars_ = rows[piv][0]
        for j in range(nvars):
            if j != col and ((vars_ >> j) & 1):
                s ^= x[j]
        x[col] = s
    return x


def forge_nums(h: int, L: int, n_pairs: int = 70) -> list[int]:
    """
    Build a list of distinct L-digit adler-preimages whose joint CRC
    conditions both equal h, via GF(2) choice bits on fixed-length blocks.
    """
    h &= 0xFFFFFFFF
    pool = make_adler_collisions(h, L, need=n_pairs * 2 + 4)
    pairs = [(pool[2 * i], pool[2 * i + 1]) for i in range(n_pairs)]

    base_nums = [a for a, _ in pairs]
    base_cat = "".join(map(str, base_nums)).encode()
    crc_base = zlib.crc32(base_cat) & 0xFFFFFFFF
    xor_base = 0
    for a, _ in pairs:
        xor_base ^= zlib.crc32(str(a).encode()) & 0xFFFFFFFF

    delta_crc = []
    delta_xor = []
    for i, (a, b) in enumerate(pairs):
        nums = base_nums[:]
        nums[i] = b
        c = zlib.crc32("".join(map(str, nums)).encode()) & 0xFFFFFFFF
        d_crc = c ^ crc_base
        d_xor = (zlib.crc32(str(a).encode()) ^ zlib.crc32(str(b).encode())) & 0xFFFFFFFF
        delta_crc.append(d_crc)
        delta_xor.append(d_xor)

    columns = [delta_crc[i] | (delta_xor[i] << 32) for i in range(n_pairs)]
    target = ((crc_base ^ h) & 0xFFFFFFFF) | (((xor_base ^ h) & 0xFFFFFFFF) << 32)
    bits = gf2_solve(columns, target, n_pairs)
    if bits is None:
        raise RuntimeError("GF(2) system inconsistent — retry with new pool")

    chosen = [pairs[i][bits[i]] for i in range(n_pairs)]
    # Verify
    assert all((zlib.adler32(str(n).encode()) & 0xFFFFFFFF) == h for n in chosen)
    assert (zlib.crc32("".join(map(str, chosen)).encode()) & 0xFFFFFFFF) == h
    xx = 0
    for n in chosen:
        xx ^= zlib.crc32(str(n).encode()) & 0xFFFFFFFF
    assert xx == h
    assert len(set(chosen)) == len(chosen)
    return chosen


# ---------------------------------------------------------------------------
# I/O against local / remote server
# ---------------------------------------------------------------------------

class Tube:
    def __init__(self, host: str | None, port: int | None, local_script: str | None):
        self.buf = b""
        self.master = None
        self.proc = None
        self.sock = None
        if local_script:
            import os
            import pty
            import subprocess
            from pathlib import Path

            script = Path(local_script).resolve()
            master, slave = pty.openpty()
            self.master = master
            self.proc = subprocess.Popen(
                ["python3", "-u", str(script)],
                stdin=slave,
                stdout=slave,
                stderr=slave,
                cwd=str(script.parent),
                close_fds=True,
            )
            os.close(slave)
            # non-blocking-ish via timeout on read with select
        else:
            self.sock = socket.create_connection((host, port), timeout=30)
            self.sock.settimeout(30)

    def _raw_read(self, n: int = 4096) -> bytes:
        import os
        import select

        if self.sock:
            return self.sock.recv(n)
        assert self.master is not None
        r, _, _ = select.select([self.master], [], [], 0.5)
        if not r:
            return b""
        try:
            return os.read(self.master, n)
        except OSError:
            return b""

    def _raw_write(self, data: bytes) -> None:
        import os

        if self.sock:
            self.sock.sendall(data)
        else:
            assert self.master is not None
            os.write(self.master, data)

    def read_until(self, marker: bytes, timeout: float = 25.0) -> bytes:
        end = time.time() + timeout
        while marker not in self.buf:
            if time.time() > end:
                raise TimeoutError(f"timeout waiting for {marker!r}, buf={self.buf!r}")
            chunk = self._raw_read()
            if chunk:
                self.buf += chunk
            elif self.proc is not None and self.proc.poll() is not None:
                # drain
                chunk = self._raw_read()
                if chunk:
                    self.buf += chunk
                if marker not in self.buf:
                    raise EOFError(f"EOF waiting for {marker!r}, buf={self.buf!r}")
        idx = self.buf.index(marker) + len(marker)
        out, self.buf = self.buf[:idx], self.buf[idx:]
        return out

    def recv_line(self, timeout: float = 25.0) -> bytes:
        return self.read_until(b"\n", timeout=timeout)

    def send_line(self, s: str) -> None:
        self._raw_write(s.encode() + b"\n")

    def close(self) -> None:
        import os

        if self.sock:
            self.sock.close()
        if self.master is not None:
            try:
                os.close(self.master)
            except OSError:
                pass
        if self.proc:
            self.proc.kill()


def _recv_some(sock: socket.socket, timeout: float = 5.0) -> bytes:
    sock.settimeout(timeout)
    try:
        return sock.recv(4096)
    except socket.timeout:
        return b""


def interact_socket(host: str, port: int) -> str:
    """Reliable remote protocol handler (plain TCP)."""
    sock = socket.create_connection((host, port), timeout=30)
    buf = b""

    def recv_until(marker: bytes, timeout: float = 20.0) -> bytes:
        nonlocal buf
        end = time.time() + timeout
        while marker not in buf:
            if time.time() > end:
                raise TimeoutError(f"wait {marker!r} buf={buf[-200:]!r}")
            chunk = _recv_some(sock, timeout=min(2.0, end - time.time()))
            if chunk:
                buf += chunk
            # connection closed?
            elif chunk == b"":
                # distinguish timeout empty vs closed: try peek
                sock.settimeout(0.2)
                try:
                    peek = sock.recv(1, socket.MSG_PEEK)
                except Exception:
                    peek = b""
                if not peek and marker not in buf:
                    raise EOFError(f"EOF wait {marker!r} buf={buf[-200:]!r}")
        idx = buf.index(marker) + len(marker)
        out, buf = buf[:idx], buf[idx:]
        return out

    def sendline(s: str) -> None:
        sock.sendall(s.encode() + b"\n")

    recv_until(b"your salt:")
    your_salt = 1 << 127
    sendline(str(your_salt))

    # collect until we have both assignments
    deadline = time.time() + 10
    text = ""
    while time.time() < deadline and ("my_salt" not in text or "salted" not in text):
        chunk = _recv_some(sock, 2.0)
        if chunk:
            buf += chunk
            text = buf.decode(errors="replace")
    blob = buf.decode(errors="replace")
    my_salt = int(blob.split("my_salt =", 1)[1].splitlines()[0].strip())
    salted = int(blob.split("salted =", 1)[1].splitlines()[0].strip())
    # keep only unread tail after salted line
    after = blob.split("salted =", 1)[1]
    nl = after.find("\n")
    buf = after[nl + 1 :].encode() if nl >= 0 else b""

    print(f"[+] my_salt = {my_salt}")
    print(f"[+] salted  = {salted}")

    t0 = time.time()
    h, L = recover_h(my_salt, your_salt, salted)
    print(f"[+] recovered h={h:#x} L={L} in {time.time()-t0:.2f}s")

    t0 = time.time()
    # 64 pairs = 64 choice bits covers CRC⊕XOR (64 eqs); keep a few extras
    nums = forge_nums(h, L, n_pairs=64)
    print(f"[+] forged {len(nums)} numbers in {time.time()-t0:.2f}s")

    # Wait for first menu, then blast the entire dialogue in one write.
    # Server alarm is 30s — per-number RTT would exceed it.
    recv_until(b"Exit")
    payload = []
    for n in nums:
        payload.append("1")
        payload.append(str(n))
    payload.append("2")
    blob = "\n".join(payload) + "\n"
    sock.sendall(blob.encode())
    print(f"[+] blasted {len(nums)} submissions ({len(blob)} bytes)")

    # read flag
    end = time.time() + 15
    data = buf
    while time.time() < end:
        chunk = _recv_some(sock, 1.0)
        if chunk:
            data += chunk
            if b"HTB{" in data or b"flag{" in data or b"MPTC{" in data:
                # try to read a bit more for full line
                data += _recv_some(sock, 0.5)
                break
    sock.close()
    text = data.decode(errors="replace")
    print(text[-500:] if len(text) > 500 else text)
    for pref in ("HTB{", "MPTC{", "flag{", "CTF{", "picoCTF{"):
        if pref in text:
            s = text.index(pref)
            return text[s : text.index("}", s) + 1]
    raise RuntimeError(f"flag not found: {text!r}")


def interact(tube: Tube) -> str:
    """Local PTY / generic tube path."""
    tube.read_until(b"your salt:")
    your_salt = 1 << 127
    tube.send_line(str(your_salt))

    line = tube.recv_line().decode()
    while "my_salt" not in line:
        line = tube.recv_line().decode()
    my_salt = int(line.split("=", 1)[1].strip())

    line = tube.recv_line().decode()
    while "salted" not in line:
        line = tube.recv_line().decode()
    salted = int(line.split("=", 1)[1].strip())

    print(f"[+] my_salt = {my_salt}")
    print(f"[+] salted  = {salted}")

    t0 = time.time()
    h, L = recover_h(my_salt, your_salt, salted)
    print(f"[+] recovered h={h:#x} L={L} in {time.time()-t0:.2f}s")

    t0 = time.time()
    nums = forge_nums(h, L, n_pairs=70)
    print(f"[+] forged {len(nums)} numbers in {time.time()-t0:.2f}s")

    for n in nums:
        tube.read_until(b"Exit")
        tube.send_line("1")
        tube.read_until(b"n:")
        tube.send_line(str(n))

    tube.read_until(b"Exit")
    tube.send_line("2")

    data = b""
    end = time.time() + 10
    while time.time() < end:
        chunk = tube._raw_read()
        if chunk:
            data += chunk
            if b"{" in data and b"}" in data:
                break
        elif tube.proc is not None and tube.proc.poll() is not None:
            break
    text = (tube.buf + data).decode(errors="replace")
    print(text)
    for pref in ("HTB{", "MPTC{", "flag{", "CTF{", "picoCTF{"):
        if pref in text:
            s = text.index(pref)
            return text[s : text.index("}", s) + 1]
    raise RuntimeError(f"flag not found in: {text!r}")


def local_selftest() -> None:
    """Offline check of crypto core with a random secret."""
    import secrets as sec

    num = sec.randbits(128)
    h_true = apply_adler(num)
    my_salt = sec.randbits(128)
    your_salt = 1 << 127
    salted = apply_adler(my_salt, num, your_salt)
    h, L = recover_h(my_salt, your_salt, salted)
    assert h == h_true, (h, h_true)
    nums = forge_nums(h, L, n_pairs=70)
    assert apply_crc(*nums) == h
    x = 0
    for n in nums:
        assert apply_adler(n) == h
        x ^= apply_crc(n)
    assert x == h
    print("[+] selftest OK")


def main() -> int:
    ap = argparse.ArgumentParser(description="Ancient Artifacts solver")
    ap.add_argument("--host", default=None, help="remote host")
    ap.add_argument("--port", type=int, default=None, help="remote port")
    ap.add_argument(
        "--local",
        default=None,
        help="path to server.py for local process solve",
    )
    ap.add_argument("--selftest", action="store_true")
    args = ap.parse_args()

    random.seed(0xC0FFEE)

    if args.selftest:
        local_selftest()
        return 0

    if not args.local and not (args.host and args.port):
        args.local = (
            "/home/kali/Documents/CNCC-2026/HTB_CTF/Crypto/AncientArtifacts/"
            "crypto_ancient_artifacts/server.py"
        )

    # Local server needs a flag.txt beside it; run with that cwd.
    local_cmd = None
    if args.local:
        import os
        from pathlib import Path

        script = Path(args.local).resolve()
        d = script.parent
        flag_path = d / "flag.txt"
        if not flag_path.exists():
            flag_path.write_text("HTB{local_test_flag_ancient_artifacts}\n")
        local_cmd = str(script)
        # Tube will chdir via env — pass absolute path; server opens flag.txt in cwd
        os.chdir(d)

    if args.host and args.port and not local_cmd:
        flag = interact_socket(args.host, args.port)
    else:
        tube = Tube(args.host, args.port, local_cmd)
        try:
            flag = interact(tube)
        finally:
            tube.close()
    print(f"[+] FLAG: {flag}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
