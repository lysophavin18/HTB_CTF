#!/usr/bin/env python3
"""Recover the Force Push flag from unreachable Git objects."""

import argparse
import re
import subprocess
from pathlib import Path


FLAG_RE = re.compile(r"HTB\{[^}\r\n]+\}")


def git(repo: Path, *args: str) -> str:
    return subprocess.check_output(["git", *args], cwd=repo, text=True, stderr=subprocess.DEVNULL)


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("repo", nargs="?", type=Path, default=Path(__file__).resolve().parent)
    args = parser.parse_args()

    fsck = git(args.repo, "fsck", "--full", "--unreachable", "--no-reflogs")
    object_ids = [line.rsplit(" ", 1)[-1] for line in fsck.splitlines() if line.startswith("unreachable ")]

    for object_id in object_ids:
        try:
            content = git(args.repo, "show", object_id)
        except subprocess.CalledProcessError:
            continue
        match = FLAG_RE.search(content)
        if match:
            print(f"[+] FLAG: {match.group(0)}")
            return

    raise SystemExit("flag not found in unreachable objects")


if __name__ == "__main__":
    main()
