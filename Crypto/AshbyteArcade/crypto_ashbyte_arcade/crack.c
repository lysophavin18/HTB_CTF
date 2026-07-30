/*
 * Crack rk[2] for the transposed 3-round AES cipher.
 * 
 * For each row of rk[2] (4 bytes, 2^32 guesses):
 *   IMC(C_row ⊕ guess) should have the property:
 *   result[1] - result[2] = 0 (in GF(2^8)) and
 *   2 * result[1] - result[0] = 0 and
 *   3 * result[1] - result[3] = 0
 *   for the correct key (differences across samples match MC coefficients).
 * 
 * Compile: gcc -O3 -march=native -o crack crack.c
 * Run: ./crack <pairs.bin>
 */

#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <stdint.h>

/* GF(2^8) arithmetic for AES */
static inline uint8_t xtime(uint8_t a) {
    return (a & 0x80) ? ((a << 1) ^ 0x1B) : (a << 1);
}

/* Multiply two GF(2^8) elements */
static uint8_t gmul(uint8_t a, uint8_t b) {
    uint8_t p = 0;
    for (int i = 0; i < 8; i++) {
        if (b & 1) p ^= a;
        a = xtime(a);
        b >>= 1;
    }
    return p;
}

/* IMC on one row (4 bytes) */
static void imc_row(const uint8_t in[4], uint8_t out[4]) {
    uint8_t t[4];
    uint8_t u = xtime(xtime(in[0] ^ in[2]));
    uint8_t v = xtime(xtime(in[1] ^ in[3]));
    t[0] = in[0] ^ u;
    t[1] = in[1] ^ v;
    t[2] = in[2] ^ u;
    t[3] = in[3] ^ v;
    
    /* Apply MC to get IMC */
    uint8_t x = t[0];
    uint8_t sum = t[0] ^ t[1] ^ t[2] ^ t[3];
    out[0] = t[0] ^ sum ^ xtime(t[0] ^ t[1]);
    out[1] = t[1] ^ sum ^ xtime(t[1] ^ t[2]);
    out[2] = t[2] ^ sum ^ xtime(t[2] ^ t[3]);
    out[3] = t[3] ^ sum ^ xtime(t[3] ^ x);
}

/* IMC table for fast computation: imc_tables[byte_pos][value] = IMC([0,...,value,...,0]) */
static uint8_t imc_tables[4][256][4];

static void init_imc_tables(void) {
    uint8_t row[4];
    for (int pos = 0; pos < 4; pos++) {
        for (int val = 0; val < 256; val++) {
            memset(row, 0, 4);
            row[pos] = val;
            imc_row(row, imc_tables[pos][val]);
        }
    }
}

/* Compute IMC of a 4-byte row using pre-computed tables */
static void compute_imc(const uint8_t guess[4], uint8_t result[4]) {
    memset(result, 0, 4);
    for (int i = 0; i < 4; i++) {
        result[0] ^= imc_tables[i][guess[i]][0];
        result[1] ^= imc_tables[i][guess[i]][1];
        result[2] ^= imc_tables[i][guess[i]][2];
        result[3] ^= imc_tables[i][guess[i]][3];
    }
}

/* Pre-computed IMC(C_row[i]) for each sample */
typedef struct {
    uint8_t row[4];
} imc_ct_t;

int main(int argc, char **argv) {
    if (argc < 2) {
        fprintf(stderr, "Usage: %s <pairs.bin>\n", argv[0]);
        fprintf(stderr, "pairs.bin: 16 * (16 + 32) = 768 bytes of (pt, ct) pairs\n");
        return 1;
    }
    
    /* Read pairs */
    uint8_t data[16 * (16 + 32)];
    FILE *f = fopen(argv[1], "rb");
    if (!f) { perror("fopen"); return 1; }
    size_t nread = fread(data, 1, sizeof(data), f);
    fclose(f);
    
    if (nread != sizeof(data)) {
        fprintf(stderr, "Expected %zu bytes, got %zu\n", sizeof(data), nread);
        return 1;
    }
    
    int npairs = 16;
    uint8_t (*pts)[16] = (uint8_t(*)[16])data;
    uint8_t (*cts)[32] = (uint8_t(*)[32])(data + 16 * 16);
    
    /* Pre-compute IMC of ciphertext rows for all 16 samples */
    imc_ct_t imc_cts[16][4]; /* [sample][row] */
    for (int s = 0; s < npairs; s++) {
        for (int r = 0; r < 4; r++) {
            uint8_t row[4] = {
                cts[s][r*4], cts[s][r*4+1], cts[s][r*4+2], cts[s][r*4+3]
            };
            imc_row(row, imc_cts[s][r].row);
        }
    }
    
    init_imc_tables();
    
    uint8_t rk2[16];
    int found_rows = 0;
    
    /* For each row of rk[2], brute force 4 bytes */
    for (int row = 0; row < 4; row++) {
        printf("Searching row %d...\n", row);
        fflush(stdout);
        
        int found = 0;
        
        /* Try all 2^32 combinations */
        for (int g3 = 0; g3 < 256 && !found; g3++) {
            for (int g2 = 0; g2 < 256 && !found; g2++) {
                for (int g1 = 0; g1 < 256 && !found; g1++) {
                    for (int g0 = 0; g0 < 256 && !found; g0++) {
                        uint8_t guess[4] = {g0, g1, g2, g3};
                        uint8_t imc_guess[4];
                        compute_imc(guess, imc_guess);
                        
                        /* Use optimized GF(2^8) operations */
                        /* gmul(2,x) = xtime(x), gmul(3,x) = xtime(x) ^ x */
                        
                        /* Quick check with 3 sample pairs */
                        int pass = 1;
                        for (int pi = 0; pi < 3 && pass; pi++) {
                            int s0 = pi, s1 = (pi + 1) % 4;
                            uint8_t v0[4], v1[4];
                            for (int b = 0; b < 4; b++) {
                                v0[b] = imc_cts[s0][row].row[b] ^ imc_guess[b];
                                v1[b] = imc_cts[s1][row].row[b] ^ imc_guess[b];
                            }
                            uint8_t d1 = v0[1] ^ v1[1];  /* diff byte 1 */
                            if (d1 != (v0[2] ^ v1[2])) { pass = 0; break; }
                            if (xtime(d1) != (v0[0] ^ v1[0])) { pass = 0; break; }
                            if ((xtime(d1) ^ d1) != (v0[3] ^ v1[3])) { pass = 0; break; }
                        }
                        
                        if (pass) {
                            /* Full verification with ALL 16 samples */
                            int verified = 1;
                            for (int s0 = 0; s0 < npairs && verified; s0++) {
                                for (int s1 = s0 + 1; s1 < npairs && verified; s1++) {
                                    uint8_t v0[4], v1[4];
                                    for (int b = 0; b < 4; b++) {
                                        v0[b] = imc_cts[s0][row].row[b] ^ imc_guess[b];
                                        v1[b] = imc_cts[s1][row].row[b] ^ imc_guess[b];
                                    }
                                    uint8_t d1 = v0[1] ^ v1[1];
                                    if (d1 != (v0[2] ^ v1[2])) { verified = 0; break; }
                                    if (xtime(d1) != (v0[0] ^ v1[0])) { verified = 0; break; }
                                    if ((xtime(d1) ^ d1) != (v0[3] ^ v1[3])) { verified = 0; break; }
                                }
                            }
                            if (verified) {
                                printf("  Row %d found: %02x %02x %02x %02x\n",
                                       row, g0, g1, g2, g3);
                                fflush(stdout);
                                rk2[row*4] = g0;
                                rk2[row*4+1] = g1;
                                rk2[row*4+2] = g2;
                                rk2[row*4+3] = g3;
                                found = 1;
                                found_rows++;
                            }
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
    
    if (found_rows == 4) {
        printf("\nrk[2]: ");
        for (int i = 0; i < 16; i++) printf("%02x", rk2[i]);
        printf("\n");
        fflush(stdout);
        
        /* Write rk2 to stdout */
        fwrite(rk2, 1, 16, stdout);
    } else {
        printf("Failed to recover all rows\n");
    }
    
    return 0;
}
