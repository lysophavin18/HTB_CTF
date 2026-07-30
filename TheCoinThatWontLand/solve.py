#!/usr/bin/env python3
"""Solver for The Coin That Won't Land — CHSH/Bell-state Oathbinding game."""

import argparse
import sys
import requests

BASE_URL = "http://154.57.164.81:31465"

# Prepare each strand as a Bell state |Phi+> = (|00> + |11>)/sqrt(2)
# Gates: H on a, then CNOT(a,b)
BELL_COMMIT = [["H", "a"], ["CX", "a", "b"]]


def new_session(base_url: str) -> dict:
    r = requests.post(f"{base_url}/api/new")
    r.raise_for_status()
    return r.json()


def commit(base_url: str, token: str) -> dict:
    # For strands=8, send 8 identical Bell-state preparations
    r = requests.post(
        f"{base_url}/api/commit",
        headers={"content-type": "application/json"},
        json={"token": token, "slots": [BELL_COMMIT] * 8},
    )
    r.raise_for_status()
    return r.json()


def peek(base_url: str, token: str, basis: str) -> dict:
    r = requests.post(
        f"{base_url}/api/peek",
        headers={"content-type": "application/json"},
        json={"token": token, "basis": basis},
    )
    r.raise_for_status()
    return r.json()


def open_round(base_url: str, token: str, values: list) -> dict:
    r = requests.post(
        f"{base_url}/api/open",
        headers={"content-type": "application/json"},
        json={"token": token, "values": values},
    )
    r.raise_for_status()
    return r.json()


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--url", default=BASE_URL)
    args = parser.parse_args()

    info = requests.get(f"{args.url}/api/oath").json()
    print("[+] oath info:", info)

    sess = new_session(args.url)
    print("[+] session:", sess)
    token = sess["token"]
    rounds = sess.get("rounds", info.get("rounds", 32))
    strands = sess.get("strands", info.get("strands", 8))

    rnd = 0
    while True:
        rnd += 1
        commit_res = commit(args.url, token)
        print(f"[+] round {rnd} commit: {commit_res}")
        c = commit_res["challenge"]
        # For Bell |Phi+>, measuring both qubits in the same basis (Z or X) is perfectly correlated.
        basis = "Z" if c == 0 else "X"
        peek_res = peek(args.url, token, basis)
        print(f"[+] round {rnd} peek basis={basis}: {peek_res}")
        values = peek_res["a_outcomes"]
        open_res = open_round(args.url, token, values)
        print(f"[+] round {rnd} open: {open_res}")
        if not open_res.get("round_held"):
            print("[-] round failed, oath broken")
            sys.exit(1)
        if "flag" in open_res:
            print(f"[+] FLAG: {open_res['flag']}")
            return
        if open_res.get("rounds_done", 0) >= open_res.get("total", rounds):
            print("[+] all rounds held but no flag returned")
            return


if __name__ == "__main__":
    main()
