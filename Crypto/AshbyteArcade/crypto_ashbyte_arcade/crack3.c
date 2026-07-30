/*
 * Recover K0 (master key) 4 bytes at a time.
 *
 * For each row of the state after MC0, the first byte depends on 4 key bytes:
 *   Row 0: state1[0,0] = 2*S(P[0]^K0[0])+3*S(P[5]^K0[5])+S(P[10]^K0[10])+S(P[15]^K0[15])
 *   Row 1: state1[1,0] = 2*S(P[4]^K0[4])+3*S(P[9]^K0[9])+S(P[14]^K0[14])+S(P[3]^K0[3])
 *   Row 2: state1[2,0] = 2*S(P[8]^K0[8])+3*S(P[13]^K0[13])+S(P[2]^K0[2])+S(P[7]^K0[7])
 *   Row 3: state1[3,0] = 2*S(P[12]^K0[12])+3*S(P[1]^K0[1])+S(P[6]^K0[6])+S(P[11]^K0[11])
 *
 * After IMC(C[s])[0] ^ S(state1[row,0]) should be CONSTANT across all 16 samples
 * if the key bytes are correct. This allows independent brute force of 4 bytes at a time.
 *
 * Compile: gcc -O3 -march=native -o crack3 crack3.c
 * Run: ./crack3 <pairs.bin>
 */

#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <stdint.h>

static const uint8_t SBOX[256] = {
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

static inline uint8_t xtime(uint8_t a) {
    return (a & 0x80) ? ((a << 1) ^ 0x1B) : (a << 1);
}

/* Imc on one row of 4 bytes */
static void imc_row(const uint8_t in[4], uint8_t out[4]) {
    uint8_t t[4];
    uint8_t u = xtime(xtime(in[0] ^ in[2]));
    uint8_t v = xtime(xtime(in[1] ^ in[3]));
    t[0] = in[0] ^ u; t[1] = in[1] ^ v;
    t[2] = in[2] ^ u; t[3] = in[3] ^ v;
    uint8_t s = t[0] ^ t[1] ^ t[2] ^ t[3];
    uint8_t x = t[0];
    out[0] = t[0] ^ s ^ xtime(t[0] ^ t[1]);
    out[1] = t[1] ^ s ^ xtime(t[1] ^ t[2]);
    out[2] = t[2] ^ s ^ xtime(t[2] ^ t[3]);
    out[3] = t[3] ^ s ^ xtime(t[3] ^ x);
}

/* MixColumns on one row: compute state1 = MC(SR(SB(P xor K))) */
static uint8_t mc_row_first(const uint8_t p[4], const uint8_t k[4]) {
    /* SR then MC on a row:
       SR values come from P[offset[0]], P[offset[1]], P[offset[2]], P[offset[3]]
       after SB and column shifts */
    uint8_t sb[4];
    for (int i = 0; i < 4; i++) sb[i] = SBOX[p[i] ^ k[i]];
    
    /* MC on [sb[0], sb[1], sb[2], sb[3]] */
    uint8_t t = sb[0] ^ sb[1] ^ sb[2] ^ sb[3];
    uint8_t u = sb[0];
    /* Return byte 0 of MC result */
    return sb[0] ^ t ^ xtime(sb[0] ^ sb[1]);
}

/* Row-specific byte indices for state1[row, 0] computation */
/* Row 0: P indices {0,5,10,15}, K indices {0,5,10,15} */
/* Row 1: P indices {4,9,14,3},  K indices {4,9,14,3} */
/* Row 2: P indices {8,13,2,7},  K indices {8,13,2,7} */
/* Row 3: P indices {12,1,6,11}, K indices {12,1,6,11} */
static const int p_idx[4][4] = {
    {0, 5, 10, 15}, {4, 9, 14, 3}, {8, 13, 2, 7}, {12, 1, 6, 11}
};
static const int k_idx[4][4] = {
    {0, 5, 10, 15}, {4, 9, 14, 3}, {8, 13, 2, 7}, {12, 1, 6, 11}
};

int main(int argc, char **argv) {
    if (argc < 2) { fprintf(stderr, "Usage: %s <pairs.bin>\n", argv[0]); return 1; }
    
    uint8_t data[16 * (16 + 32)];
    FILE *f = fopen(argv[1], "rb");
    if (!f) { perror("fopen"); return 1; }
    size_t nread = fread(data, 1, sizeof(data), f);
    fclose(f);
    if (nread != sizeof(data)) { fprintf(stderr, "Size mismatch\n"); return 1; }
    
    int npairs = 16;
    uint8_t (*pts)[16] = (uint8_t(*)[16])data;
    uint8_t (*cts)[32] = (uint8_t(*)[32])(data + 16 * 16);
    
    /* Pre-compute IMC of ciphertext row 0, byte 0 for each sample */
    uint8_t imc_ct0[16]; /* imc(ct_row0)[0] for each sample */
    for (int s = 0; s < npairs; s++) {
        uint8_t row[4] = {cts[s][0], cts[s][1], cts[s][2], cts[s][3]};
        uint8_t imc_out[4];
        imc_row(row, imc_out);
        imc_ct0[s] = imc_out[0];
    }
    
    uint8_t key[16];
    memset(key, 0, 16);
    int found_bytes = 0;
    
    for (int row = 0; row < 4; row++) {
        printf("Searching row %d (key indices %d,%d,%d,%d)...\n",
               row, k_idx[row][0], k_idx[row][1], k_idx[row][2], k_idx[row][3]);
        fflush(stdout);
        
        int found = 0;
        const int *ki = k_idx[row];
        const int *pi = p_idx[row];
        
        /* Brute force 4 key bytes */
        for (int g3 = 0; g3 < 256 && !found; g3++) {
            for (int g2 = 0; g2 < 256 && !found; g2++) {
                for (int g1 = 0; g1 < 256 && !found; g1++) {
                    for (int g0 = 0; g0 < 256 && !found; g0++) {
                        uint8_t guess_k[4] = {(uint8_t)g0, (uint8_t)g1, (uint8_t)g2, (uint8_t)g3};
                        
                        /* Compute state1[row, 0] for each sample */
                        uint8_t ref_implied = 0;
                        int first = 1;
                        int pass = 1;
                        
                        for (int s = 0; s < npairs && pass; s++) {
                            /* state1 = MC(SR(SB(P xor K))) for this row */
                            uint8_t sb[4];
                            for (int i = 0; i < 4; i++) {
                                sb[i] = SBOX[pts[s][pi[i]] ^ guess_k[i]];
                            }
                            
                            /* MC byte 0: 2*sb[0] + 3*sb[1] + sb[2] + sb[3] */
                            uint8_t state1 = 
                                xtime(sb[0]) ^ (xtime(sb[1]) ^ sb[1]) ^ sb[2] ^ sb[3];
                            
                            /* A = S(state1) */
                            uint8_t A = SBOX[state1];
                            
                            /* Implied IMC(rk2) byte = IMC(C)[0] ^ A */
                            uint8_t implied = imc_ct0[s] ^ A;
                            
                            if (first) {
                                ref_implied = implied;
                                first = 0;
                            } else if (implied != ref_implied) {
                                pass = 0;
                            }
                        }
                        
                        if (pass) {
                            printf("  Row %d found: k[%d]=%02x k[%d]=%02x k[%d]=%02x k[%d]=%02x\n",
                                   row, ki[0], g0, ki[1], g1, ki[2], g2, ki[3], g3);
                            fflush(stdout);
                            key[ki[0]] = g0; key[ki[1]] = g1;
                            key[ki[2]] = g2; key[ki[3]] = g3;
                            found = 1;
                            found_bytes += 4;
                        }
                    }
                }
            }
        }
        
        if (!found) {
            printf("  Row %d NOT FOUND\n", row);
            fflush(stdout);
        }
    }
    
    if (found_bytes == 16) {
        printf("\nMaster key: ");
        for (int i = 0; i < 16; i++) printf("%02x", key[i]);
        printf("\n");
        fflush(stdout);
        fwrite(key, 1, 16, stdout);
        return 0;
    }
    
    printf("Failed - only recovered %d bytes\n", found_bytes);
    return 1;
}
