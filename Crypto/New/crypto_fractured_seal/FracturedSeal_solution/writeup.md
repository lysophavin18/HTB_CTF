# Fractured Seal

## Category

Crypto

## Summary

The encryptor creates a normal 2048-bit RSA key, stores the full private key, and encrypts the flag with textbook RSA:

```python
c = pow(m, e, n)
```

The supplied `fractured_seal.pem` is a damaged PKCS#1 private key. Even though most of the private exponent and prime fields are masked, the visible ASN.1/base64 fragments leak enough information to factor `n`.

## Leak

From the PEM:

- The beginning of the DER structure leaks almost the whole modulus `n`.
- The missing final modulus byte has only four possible values, because the next DER bytes must be the RSA exponent INTEGER header `02 03`.
- Two of those candidates are even and can be discarded.
- A later visible fragment decodes as:

```text
da 6b 02 81 81 00 c0 b1 b1 ...
```

This means:

- `p mod 2^16 = 0xda6b`
- `q` starts with the leaked high bytes beginning `c0 b1 b1 ...`

The high 73 bytes of the 128-byte prime `q` are known, leaving only 55 unknown bytes, i.e. 440 unknown bits.

## Technique

Let:

```text
q = q_high * 2^440 + x
```

where `x < 2^440`.

Because `q` is a 1024-bit factor of the 2048-bit modulus `n`, this is a univariate Coppersmith partial-factor problem. The unknown suffix is below the `N^(1/4)` threshold, so Sage's `small_roots` recovers `x`.

Then:

```text
p = n // q
d = e^-1 mod (p-1)(q-1)
m = c^d mod n
```

## Usage

```bash
sage solve.sage fractured_seal.pem flag.enc
```

or:

```bash
python3 solve.py fractured_seal.pem flag.enc
```

The Python wrapper requires `sage` to be installed in `PATH`.

## Files

- `encrypt.py` - original challenge encryption script
- `fractured_seal.pem` - damaged RSA private key
- `flag.enc` - RSA ciphertext
- `solve.sage` - Coppersmith solver
- `solve.py` - Sage wrapper

## Final flag

Run the solver against the provided files to print:

```text
[+] FLAG: ...
```
