#!/usr/bin/env python3
"""Print recovered answers for HTB 'The Ash-Binder Signature'."""

ANSWERS = [
    ("Compromised user/group", "kingmaelor:crownspire"),
    ("Malicious binary", "/srv/AshShare/linux_sys_updater"),
    ("AES key MD5", "0d51a366f5567df0ed560a89d49adef7"),
    ("Client ID prefix", "ASH_CLI_"),
    ("Upload command", "UPLD_FILE"),
    ("Command output variable", "Kd3uD9"),
    ("Second executed command", "ls -la /etc"),
    ("Second downloaded file", "/etc/hosts"),
    ("Persistence credentials", "backup_usr:9cq3jPVN6Me1"),
    ("Persistence file", "/home/kingmaelor/.local/share/.systemd-helper"),
    ("Reverse shell", "141.101.64.3:53"),
]


def main() -> None:
    for label, answer in ANSWERS:
        print(f"[+] {label}: {answer}")


if __name__ == "__main__":
    main()
