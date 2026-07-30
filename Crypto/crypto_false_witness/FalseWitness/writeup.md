# False Witness

## Category

Crypto

## Summary

The server encrypts the flag with a random 256-bit AES key. For each key bit, its
oracle returns either:

- a uniformly random 256-bit integer when the bit is `0`; or
- one of two public-key values `G^s mod P` when the bit is `1`.

The client controls `G`. Choosing `G = P - 1`, equivalent to `-1 mod P`, makes
every public-key value equal to only `1` or `P - 1`:

```text
(P - 1)^s mod P = (-1)^s mod P ∈ {1, P - 1}
```

Therefore, an oracle result in `{1, P - 1}` identifies a key bit of `1`.
Any other result identifies a key bit of `0`. A random result for a zero bit
accidentally landing in that two-element set has probability `2 / 2^256`, which
is negligible.

After querying all 256 offsets, concatenate the bits in server order, convert
them to 32 bytes, and decrypt the supplied AES-ECB ciphertext.

## Technique

Chosen-generator subgroup collapse / degenerate exponentiation.

The server validates only:

```python
1 < G < P
```

so `G = P - 1` is accepted even though it has order 2.

## Key Commands

```bash
python3 -m py_compile solve.py
python3 solve.py HOST PORT
```

## Solve Script Usage

```bash
python3 solve.py challenge.example 31337
```

Expected output:

```text
[+] AES key: <64 hex characters>
[+] FLAG: MPTC{...}
```

## Final Flag

The final flag is recovered from the live challenge service. It is not embedded
in the provided `server.py`.
