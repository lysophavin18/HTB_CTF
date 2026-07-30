/*
 * Crack rk[2] for the 3-round transposed AES cipher.
 * 
 * For each row of rk[2] (4 bytes, 2^32 guesses):
 *   After IMC(C_row ⊕ rk2_row), 3 of 4 bytes are CONSTANT across all samples.
 *   Which 3 bytes are constant depends on which column has the active byte.
 *   
 *   For a δ-set varying byte 5 (state position row=1, col=1):
 *     Row 0: active at col 0 → bytes 1,2,3 constant → check IMC[1], IMC[2], IMC[3]
 *     Row 1: active at col 3 → bytes 0,1,2 constant → check IMC[0], IMC[1], IMC[2]
 *     Row 2: active at col 2 → bytes 0,1,3 constant → check IMC[0], IMC[1], IMC[3]
 *     Row 3: active at col 1 → bytes 0,2,3 constant → check IMC[0], IMC[2], IMC[3]
 *
 * Compile: gcc -O3 -march=native -o crack2 crack2.c
 * Run: ./crack2 <pairs.bin>
 */

#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <stdint.h>

static inline uint8_t xtime(uint8_t a) {
    return (a & 0x80) ? ((a << 1) ^ 0x1B) : (a << 1);
}

/* IMC on one row (4 bytes) - uses the transposed AES IMC */
static void imc_row(const uint8_t in[4], uint8_t out[4]) {
    uint8_t t[4];
    uint8_t u = xtime(xtime(in[0] ^ in[2]));
    uint8_t v = xtime(xtime(in[1] ^ in[3]));
    t[0] = in[0] ^ u;
    t[1] = in[1] ^ v;
    t[2] = in[2] ^ u;
    t[3] = in[3] ^ v;
    uint8_t s = t[0] ^ t[1] ^ t[2] ^ t[3];
    uint8_t x = t[0];
    out[0] = t[0] ^ s ^ xtime(t[0] ^ t[1]);
    out[1] = t[1] ^ s ^ xtime(t[1] ^ t[2]);
    out[2] = t[2] ^ s ^ xtime(t[2] ^ t[3]);
    out[3] = t[3] ^ s ^ xtime(t[3] ^ x);
}

/* Pre-computed IMC tables: imc_tables[byte_pos][value][output_byte] */
static uint8_t imc_tables[4][256][4];

static void init_tables(void) {
    uint8_t row[4];
    for (int bp = 0; bp < 4; bp++) {
        for (int v = 0; v < 256; v++) {
            memset(row, 0, 4);
            row[bp] = v;
            imc_row(row, imc_tables[bp][v]);
        }
    }
}

/* Compute IMC of a 4-byte guess using table lookup */
static void compute_imc(const uint8_t guess[4], uint8_t out[4]) {
    out[0] = imc_tables[0][guess[0]][0] ^ imc_tables[1][guess[1]][0] ^
             imc_tables[2][guess[2]][0] ^ imc_tables[3][guess[3]][0];
    out[1] = imc_tables[0][guess[0]][1] ^ imc_tables[1][guess[1]][1] ^
             imc_tables[2][guess[2]][1] ^ imc_tables[3][guess[3]][1];
    out[2] = imc_tables[0][guess[0]][2] ^ imc_tables[1][guess[1]][2] ^
             imc_tables[2][guess[2]][2] ^ imc_tables[3][guess[3]][2];
    out[3] = imc_tables[0][guess[0]][3] ^ imc_tables[1][guess[1]][3] ^
             imc_tables[2][guess[2]][3] ^ imc_tables[3][guess[3]][3];
}

/* Constant byte positions for each row (derived from empirical testing) */
/* These are the bytes that are IDENTICAL across all 16 δ-set samples */
static const int const_pos[4][2] = {
    {1, 2},  /* row 0: bytes 1,2 are constant */
    {0, 1},  /* row 1: bytes 0,1 are constant */
    {0, 3},  /* row 2: bytes 0,3 are constant */
    {2, 3},  /* row 3: bytes 2,3 are constant */
};

int main(int argc, char **argv) {
    if (argc < 2) {
        fprintf(stderr, "Usage: %s <pairs.bin>\n", argv[0]);
        return 1;
    }
    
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
    uint8_t (*cts)[32] = (uint8_t(*)[32])(data + 16 * 16);
    
    init_tables();
    
    /* Pre-compute IMC of ciphertext rows for all samples */
    uint8_t imc_ct[16][4][4]; /* [sample][row][byte] */
    for (int s = 0; s < npairs; s++) {
        for (int r = 0; r < 4; r++) {
            imc_row(&cts[s][r*4], imc_ct[s][r]);
        }
    }
    
    uint8_t rk2[16];
    memset(rk2, 0, 16);
    int found_rows = 0;
    
    for (int row = 0; row < 4; row++) {
        printf("Searching row %d...\n", row);
        fflush(stdout);
        
        const int *cpos = const_pos[row];
        int found = 0;
        
        /* Brute force 4 bytes of this row's rk[2] */
        for (int g3 = 0; g3 < 256 && !found; g3++) {
            for (int g2 = 0; g2 < 256 && !found; g2++) {
                for (int g1 = 0; g1 < 256 && !found; g1++) {
                    for (int g0 = 0; g0 < 256 && !found; g0++) {
                        uint8_t guess[4] = {g0, g1, g2, g3};
                        uint8_t ig[4];
                        compute_imc(guess, ig);
                        
                        int pass = 1;
                        /* Check constant byte positions across ALL samples */
                        for (int ci = 0; ci < 2 && pass; ci++) {
                            int bp = cpos[ci];
                            uint8_t ref = imc_ct[0][row][bp] ^ ig[bp];
                            for (int s = 1; s < npairs && pass; s++) {
                                if ((imc_ct[s][row][bp] ^ ig[bp]) != ref) {
                                    pass = 0;
                                }
                            }
                        }
                        
                        if (pass) {
                            printf("  Row %d found: %02x %02x %02x %02x\n",
                                   row, g0, g1, g2, g3);
                            fflush(stdout);
                            memcpy(&rk2[row*4], guess, 4);
                            found = 1;
                            found_rows++;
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
        fwrite(rk2, 1, 16, stdout);
        return 0;
    }
    
    printf("Failed to recover all rows\n");
    return 1;
}
