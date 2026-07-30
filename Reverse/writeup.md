# Cinderbound

## Category

ReverseEnginner

## Summary

`cinderbound.mpy` is a MicroPython `.mpy` bytecode file. The module contains a single useful function, `judge(syllable)`, which transforms the input string into a list of bytes and compares it to a constant tuple.

Recovered syllable:

```text
c1nd3rbound_v0w5
```

Final flag:

```text
MPTC{c1nd3rbound_v0w5}
```

## Triage

```bash
file cinderbound.mpy
python3 - <<'PY'
from pathlib import Path
import hashlib
p = Path("cinderbound.mpy")
print(p.read_bytes()[:16])
print(hashlib.sha256(p.read_bytes()).hexdigest())
PY
```

Useful facts:

- Header begins with `M\x06`, identifying MicroPython `.mpy` version 6.
- SHA-256: `761959aa6fca19e924d879de39d47e321e0684ade2ba5afe658f6414f4fd8fe6`
- qstr/object tables identify `judge_src.py`, `judge`, `syllable`, and the key constants.
- Constant tuple:

```python
(57, 129, 154, 31, 199, 192, 73, 243, 43, 176, 255, 173, 54, 203, 67, 15)
```

## Recovered logic

The relevant bytecode reconstructs to:

```python
def judge(syllable):
    target = (57, 129, 154, 31, 199, 192, 73, 243,
              43, 176, 255, 173, 54, 203, 67, 15)
    state = 90
    out = []
    i = 0

    while i < len(syllable):
        v = ord(syllable[i]) ^ state ^ ((i * 13) & 255)
        state = (state + ord(syllable[i])) & 255
        out.append(v)
        i += 1

    return out == list(target)
```

Because the transformation emits one target byte per input character, invert each position:

```python
ch = target[i] ^ state ^ ((i * 13) & 0xff)
state = (state + ch) & 0xff
```

## Solve script usage

```bash
python3 solve.py
```

Expected output:

```text
[+] syllable: c1nd3rbound_v0w5
[+] FLAG: MPTC{c1nd3rbound_v0w5}
```

## Final flag

```text
MPTC{c1nd3rbound_v0w5}
```
