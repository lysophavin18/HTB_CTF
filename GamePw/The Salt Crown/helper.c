#include <windows.h>
#include <stdint.h>
#include <stdio.h>
#include <string.h>

typedef struct { void *ptr; uint64_t len; } Vec;
typedef void (__fastcall *fill32_t)(uint8_t *out);
typedef uint8_t (__fastcall *hash_t)(Vec *in, uint8_t *out);

static void dump(const char *name, const uint8_t *buf, size_t n) {
    printf("%s", name);
    for (size_t i = 0; i < n; i++) printf("%02x", buf[i]);
    printf("\n");
}

int main(void) {
    HMODULE h = LoadLibraryA("challenge_core_unpacked.dll");
    if (!h) { printf("LoadLibrary failed %lu\n", GetLastError()); return 1; }
    uint8_t *base = (uint8_t *)h;
    uint8_t a[32], b[32], c[32], k[64], out[32];
    memset(a,0,32); memset(b,0,32); memset(c,0,32); memset(k,0,64); memset(out,0,32);
    ((fill32_t)(base + 0x8620))(a);
    ((fill32_t)(base + 0x86a0))(b);
    ((fill32_t)(base + 0x8720))(c);
    for (int i=0;i<32;i++) k[i] = a[i]^b[i]^c[i];
    dump("a=",a,32); dump("b=",b,32); dump("c=",c,32); dump("k0=",k,32);

    uint8_t trans[64] = {
        0x53,0x43,0x54,0x52,0x01,0,0,0,
        0x19,1,1,0,1,0,0,0,
        0x2d,2,3,0,0,0,0,0,
        0x43,3,7,0,0,0,0,0,
        0x58,4,0x0f,0,0,0,0,0,
        0x6e,5,0x1f,0,0,0,0,0,
        0x81,6,0x3f,0,0,0,0,0,
        0xb7,7,0x7f,0,0,0,0,0
    };
    Vec vin = { trans, 64 };
    uint8_t ok = ((hash_t)(base + 0x58b0))(&vin, out);
    printf("hash_ok=%u\n", ok);
    dump("hash=", out, 32);
    return 0;
}
