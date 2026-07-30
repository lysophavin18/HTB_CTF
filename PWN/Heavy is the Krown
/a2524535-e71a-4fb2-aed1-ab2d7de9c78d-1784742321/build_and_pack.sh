#!/bin/sh
set -eu
BASE=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
EXTRACT="$BASE/extracted"
OUT="$BASE/derived-initramfs-with-exploit.cpio.gz"
CC=${CC:-gcc}
$CC -static -O2 -Wall -Wextra "$BASE/exploit.c" -o "$BASE/exploit" || $CC -O2 -Wall -Wextra "$BASE/exploit.c" -o "$BASE/exploit"
cp "$BASE/exploit" "$EXTRACT/exploit"; chmod 755 "$EXTRACT/exploit"
( cd "$EXTRACT" && find . -print0 | cpio --null -o --format=newc | gzip -9 ) > "$OUT"
echo "[+] built $BASE/exploit and $OUT"
echo "[+] boot with run.sh options but -initrd '$OUT', then run /exploit [--slide 0x...]"
