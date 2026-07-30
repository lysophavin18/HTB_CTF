# The Ashen Field

## Category

Crypto

## Summary

The public key is a vector of 137 multivariate polynomials over GF(2). The
secret 137-bit integer is encrypted by evaluating those polynomials on
`KEY.bits()`.

Although the printed public key contains powers `x_i^2` and `x_i^4`, evaluation
is done on bits. For any bit `x` in `{0,1}`:

```text
x^2 = x
x^4 = x
```

So each printed polynomial collapses to a linear equation over GF(2). The
encrypted key is just a linear system.

One more Sage detail matters: `Integer.bits()` returns bits least-significant
first. Therefore the recovered message vector must be converted back with:

```python
KEY = sum(bit << i for i, bit in enumerate(bits))
```

not by reading the list as a big-endian binary string.

## Technique

1. Parse the public polynomials from `output.txt`.
2. Replace every `x_i^2` and `x_i^4` term by `x_i`.
3. XOR duplicate appearances of the same variable.
4. Move constants to the right-hand side.
5. Solve the GF(2) linear system.
6. Enumerate the two free variables from the rank-135 system.
7. Convert each candidate bit vector from Sage little-endian order to an integer.
8. Derive `SHA256(str(KEY))` and AES-ECB decrypt the flag.
9. Use PKCS#7 padding to identify the correct candidate.

## Usage

```bash
python3 solve.py output.txt
```

The script works with either `pycryptodome` or `cryptography` installed.

## Result

```text
[+] KEY: 110621486878801192554077110255801668498185
[+] FLAG: HTB{e1th3r_gr0bn3r_0r_v4r13ty___1t_st1ll_w0rks!th4nks_f4l4y_f0r_y0ur_4tt4ck_0n_HFE}
```
