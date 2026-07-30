/*
 * Recover 4 key bytes at a time, checking ALL active rows simultaneously.
 * For δ-set where byte 6 varies (activating state1 Rows 0 and 3):
 *
 * Set A = K0[0,5,10,15] → check Row 0 byte 0, Row 1 byte 3, Row 2 byte 2, Row 3 byte 1
 * Set B = K0[12,1,6,11] → check Row 0 byte 3, Row 1 byte 2, Row 2 byte 1, Row 3 byte 0
 *
 * Each check verifies IMC(C)[ab] ^ S(state1[row,col]) is constant across samples.
 */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <stdint.h>

static const uint8_t SB[256] = {
    0x63,0x7c,0x77,0x7b,0xf2,0x6b,0x6f,0xc5,0x30,0x01,0x67,0x2b,0xfe,0xd7,0xab,0x76,
    0xca,0x82,0xc9,0x7d,0xfa,0x59,0x47,0xf0,0xad,0xd4,0xa2,0xaf,0x9c,0xa4,0x72,0xc0,
    0xb7,0xfd,0x93,0x26,0x36,0x3f,0xf7,0xcc,0x34,0xa5,0xe5,0xf1,0x71,0xd8,0x31,0x15,
    0x04,0xc7,0x23,0xc3,0x18,0x96,0x05,0x9a,0x07,0x12,0x80,0xe2,0xeb,0x27,0xb2,0x75,
    0x09,0x83,0x2c,0x1a,0x1b,0x6e,0x5a,0xa0,0x52,0x3b,0xd6,0xb3,0x29,0xe3,0x2f,0x84,
    0x53,0xd1,0x00,0xed,0x20,0xfc,0xb1,0x5b,0x6a,0xcb,0xbe,0x39,0x4a,0x4c,0x58,0xcf,
    0xd0,0xef,0xaa,0xfb,0x43,0x4d,0x33,0x85,0x45,0xf9,0x02,0x7f,0x50,0x3c,0x9f,0xa8,
    0x51,0xa3,0x40,0x8f,0x92,0x9d,0x38,0xf5,0xbc,0xb6,0xda,0x21,0x10,0xff,0xf3,0xd2,
    0xcd,0x0c,0x13,0xec,0x5f,0x97,0x44,0x17,0xc4,0xa7,0x7e,0x3d,0x64,0x5d,0x19,0x73,
    0x60,0x81,0x4f,0xdc,0x22,0x2a,0x90,0x88,0x46,0xee,0xb8,0x14,0xde,0x5e,0x0b,0xdb,
    0xe0,0x32,0x3a,0x0a,0x49,0x06,0x24,0x5c,0xc2,0xd3,0xac,0x62,0x91,0x95,0xe4,0x79,
    0xe7,0xc8,0x37,0x6d,0x8d,0xd5,0x4e,0xa9,0x6c,0x56,0xf4,0xea,0x65,0x7a,0xae,0x08,
    0xba,0x78,0x25,0x2e,0x1c,0xa6,0xb4,0xc6,0xe8,0xdd,0x74,0x1f,0x4b,0xbd,0x8b,0x8a,
    0x70,0x3e,0xb5,0x66,0x48,0x03,0xf6,0x0e,0x61,0x35,0x57,0xb9,0x86,0xc1,0x1d,0x9e,
    0xe1,0xf8,0x98,0x11,0x69,0xd9,0x8e,0x94,0x9b,0x1e,0x87,0xe9,0xce,0x55,0x28,0xdf,
    0x8c,0xa1,0x89,0x0d,0xbf,0xe6,0x42,0x68,0x41,0x99,0x2d,0x0f,0xb0,0x54,0xbb,0x16
};

static inline uint8_t xt(uint8_t a) { return (a&0x80)?((a<<1)^0x1B):(a<<1); }

static void imc_r(const uint8_t in[4], uint8_t out[4]) {
    uint8_t t[4], u = xt(xt(in[0]^in[2])), v = xt(xt(in[1]^in[3]));
    t[0]=in[0]^u; t[1]=in[1]^v; t[2]=in[2]^u; t[3]=in[3]^v;
    uint8_t s=t[0]^t[1]^t[2]^t[3], x=t[0];
    out[0]=t[0]^s^xt(t[0]^t[1]); out[1]=t[1]^s^xt(t[1]^t[2]);
    out[2]=t[2]^s^xt(t[2]^t[3]); out[3]=t[3]^s^xt(t[3]^x);
}

/* For set A (K0[0,5,10,15]):
   Row 0 byte 0: state1 = 2*SB[P[0]^K[0]] + 3*SB[P[5]^K[5]] + SB[P[10]^K[10]] + SB[P[15]^K[15]]
   Row 1 byte 3: state1 = 3*SB[P[0]^K[0]] + SB[P[5]^K[5]] + SB[P[10]^K[10]] + 2*SB[P[15]^K[15]]
   Row 2 byte 2: state1 = SB[P[0]^K[0]] + SB[P[5]^K[5]] + 2*SB[P[10]^K[10]] + 3*SB[P[15]^K[15]]
   Row 3 byte 1: state1 = SB[P[0]^K[0]] + 2*SB[P[5]^K[5]] + 3*SB[P[10]^K[10]] + SB[P[15]^K[15]]
*/
static uint8_t state1_A(int mc_byte, const uint8_t p[4], const uint8_t k[4]) {
    uint8_t a=SB[p[0]^k[0]], b=SB[p[1]^k[1]], c=SB[p[2]^k[2]], d=SB[p[3]^k[3]];
    switch (mc_byte) {
        case 0: return xt(a)^(xt(b)^b)^c^d;        /* 2a + 3b + c + d */
        case 1: return a^xt(b)^(xt(c)^c)^d;        /* a + 2b + 3c + d */
        case 2: return a^b^xt(c)^(xt(d)^d);        /* a + b + 2c + 3d */
        case 3: return (xt(a)^a)^b^c^xt(d);        /* 3a + b + c + 2d */
    }
    return 0;
}

/* For set B (K0[12,1,6,11]):
   Row 0 byte 3: state1 = 3*SB[P[12]^K[12]] + SB[P[1]^K[1]] + SB[P[6]^K[6]] + 2*SB[P[11]^K[11]]
   Row 1 byte 2: state1 = SB[P[12]^K[12]] + SB[P[1]^K[1]] + 2*SB[P[6]^K[6]] + 3*SB[P[11]^K[11]]
   Row 2 byte 1: state1 = SB[P[12]^K[12]] + 2*SB[P[1]^K[1]] + 3*SB[P[6]^K[6]] + SB[P[11]^K[11]]
   Row 3 byte 0: state1 = 2*SB[P[12]^K[12]] + 3*SB[P[1]^K[1]] + SB[P[6]^K[6]] + SB[P[11]^K[11]]
*/
static uint8_t state1_B(int mc_byte, const uint8_t p[4], const uint8_t k[4]) {
    uint8_t a=SB[p[0]^k[0]], b=SB[p[1]^k[1]], c=SB[p[2]^k[2]], d=SB[p[3]^k[3]];
    switch (mc_byte) {
        case 0: return xt(a)^(xt(b)^b)^c^d;        /* 2a + 3b + c + d */
        case 1: return a^xt(b)^(xt(c)^c)^d;        /* a + 2b + 3c + d */
        case 2: return a^b^xt(c)^(xt(d)^d);        /* a + b + 2c + 3d */
        case 3: return (xt(a)^a)^b^c^xt(d);        /* 3a + b + c + 2d */
    }
    return 0;
}

/* For Set A check: row->byte, byte->mc_idx, P indices, K indices */
/* {row, active_byte, mc_byte, p0, p1, p2, p3} */
static const int setA_checks[4][7] = {
    {0, 0, 0, 0, 5, 10, 15},  /* Row 0, byte 0, mc_idx 0: P[0,5,10,15] */
    {1, 3, 3, 0, 5, 10, 15},  /* Row 1, byte 3, mc_idx 3: P[0,5,10,15] */
    {2, 2, 2, 0, 5, 10, 15},  /* Row 2, byte 2, mc_idx 2: P[0,5,10,15] */
    {3, 1, 1, 0, 5, 10, 15},  /* Row 3, byte 1, mc_idx 1: P[0,5,10,15] */
};
/* K indices for Set A: {0, 5, 10, 15} */
static const int kA[4] = {0, 5, 10, 15};

static const int setB_checks[4][7] = {
    {0, 3, 3, 12, 1, 6, 11},  /* Row 0, byte 3, mc_idx 3: P[12,1,6,11] */
    {1, 2, 2, 12, 1, 6, 11},  /* Row 1, byte 2, mc_idx 2: P[12,1,6,11] */
    {2, 1, 1, 12, 1, 6, 11},  /* Row 2, byte 1, mc_idx 1: P[12,1,6,11] */
    {3, 0, 0, 12, 1, 6, 11},  /* Row 3, byte 0, mc_idx 0: P[12,1,6,11] */
};
static const int kB[4] = {12, 1, 6, 11};

int main(int argc, char **argv) {
    if (argc < 2) { fprintf(stderr, "Usage: %s <pairs.bin>\n", argv[0]); return 1; }
    
    uint8_t data[768]; /* maximum 16 * 48 bytes */
    FILE *f = fopen(argv[1], "rb");
    if (!f) { perror("fopen"); return 1; }
    size_t n = fread(data, 1, sizeof(data), f);
    fclose(f);
    int np = (int)(n / 48);
    if (n % 48 != 0 || np < 2) { fprintf(stderr, "Bad size: %zu\n", n); return 1; }
    
    uint8_t (*pts)[16] = (uint8_t(*)[16])data;
    uint8_t (*cts)[32] = (uint8_t(*)[32])(data + np * 16);
    
    /* Pre-compute IMC for each sample's 4 rows, all 4 bytes */
    uint8_t imc_all[16][4][4];
    for (int s = 0; s < np; s++)
        for (int r = 0; r < 4; r++)
            imc_r(&cts[s][r*4], imc_all[s][r]);
    
    uint8_t key[16]; memset(key, 0, 16);
    int found = 0;
    
    /* Set A: K[0,5,10,15] */
    printf("Set A (K[0,5,10,15])...\n"); fflush(stdout);
    for (int g3 = 0; g3 < 256 && !found; g3++) {
        for (int g2 = 0; g2 < 256 && !found; g2++) {
            for (int g1 = 0; g1 < 256 && !found; g1++) {
                for (int g0 = 0; g0 < 256 && !found; g0++) {
                    uint8_t gk[4] = {(uint8_t)g0, (uint8_t)g1, (uint8_t)g2, (uint8_t)g3};
                    
                    int pass = 1;
                    for (int ci = 0; ci < 4 && pass; ci++) {
                        int row = setA_checks[ci][0], ab = setA_checks[ci][1];
                        int mc = setA_checks[ci][2];
                        int pi0 = setA_checks[ci][3], pi1 = setA_checks[ci][4];
                        int pi2 = setA_checks[ci][5], pi3 = setA_checks[ci][6];
                        
                        uint8_t ref = 0;
                        int first = 1;
                        for (int s = 0; s < np; s++) {
                            uint8_t p[4] = {pts[s][pi0], pts[s][pi1], pts[s][pi2], pts[s][pi3]};
                            uint8_t st1 = state1_A(mc, p, gk);
                            uint8_t A = SB[st1];
                            uint8_t val = imc_all[s][row][ab] ^ A;
                            if (first) { ref = val; first = 0; }
                            else if (val != ref) { pass = 0; break; }
                        }
                        if (!pass) break;
                    }
                    
                    if (pass) {
                        printf("  A: K[0]=%02x K[5]=%02x K[10]=%02x K[15]=%02x\n", g0, g1, g2, g3);
                        key[0]=g0; key[5]=g1; key[10]=g2; key[15]=g3; found=1;
                    }
                }
            }
        }
        if (g3 % 16 == 0 && g3 > 0) { printf("  progress: g3=%d/256\n", g3); fflush(stdout); }
    }
    if (!found) { printf("Set A NOT FOUND\n"); fflush(stdout); }
    
    /* Set B: K[12,1,6,11] */
    found = 0;
    printf("Set B (K[12,1,6,11])...\n"); fflush(stdout);
    for (int g3 = 0; g3 < 256 && !found; g3++) {
        for (int g2 = 0; g2 < 256 && !found; g2++) {
            for (int g1 = 0; g1 < 256 && !found; g1++) {
                for (int g0 = 0; g0 < 256 && !found; g0++) {
                    uint8_t gk[4] = {(uint8_t)g0, (uint8_t)g1, (uint8_t)g2, (uint8_t)g3};
                    
                    int pass = 1;
                    for (int ci = 0; ci < 4 && pass; ci++) {
                        int row = setB_checks[ci][0], ab = setB_checks[ci][1];
                        int mc = setB_checks[ci][2];
                        int pi0 = setB_checks[ci][3], pi1 = setB_checks[ci][4];
                        int pi2 = setB_checks[ci][5], pi3 = setB_checks[ci][6];
                        
                        uint8_t ref = 0;
                        int first = 1;
                        for (int s = 0; s < np; s++) {
                            uint8_t p[4] = {pts[s][pi0], pts[s][pi1], pts[s][pi2], pts[s][pi3]};
                            uint8_t st1 = state1_B(mc, p, gk);
                            uint8_t A = SB[st1];
                            uint8_t val = imc_all[s][row][ab] ^ A;
                            if (first) { ref = val; first = 0; }
                            else if (val != ref) { pass = 0; break; }
                        }
                        if (!pass) break;
                    }
                    
                    if (pass) {
                        printf("  B: K[12]=%02x K[1]=%02x K[6]=%02x K[11]=%02x\n", g0, g1, g2, g3);
                        key[12]=g0; key[1]=g1; key[6]=g2; key[11]=g3; found=1;
                    }
                }
            }
        }
        if (g3 % 16 == 0 && g3 > 0) { printf("  progress: g3=%d/256\n", g3); fflush(stdout); }
    }
    
    if (found) {
        printf("\nPartial key found: ");
        for (int i = 0; i < 16; i++) printf("%02x", key[i]);
        printf("\n");
        printf("Missing bytes at indices: ");
        for (int i = 0; i < 16; i++) {
            int is_known = (i==0||i==1||i==5||i==6||i==10||i==11||i==12||i==15);
            if (!is_known) printf("%d ", i);
        }
        printf("\n");
        fflush(stdout);
    }
    return found ? 0 : 1;
}
