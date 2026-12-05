#include "rle.h"
#include "fileop.h"
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

unsigned long long checksum(TomoritettAdat* t) {
    unsigned long long cs = 0;

    const RleBlokk* end = t->blokkok + t->blokkok_szama;
    for (const RleBlokk* p = t->blokkok; p < end; p++) {
        cs = cs * 31;
        cs = cs + (unsigned int)p->karakter + (unsigned int)p->darabszam;
        cs = cs % 1000000007;
    }

    return cs;
}

TomoritettAdat* tomorit(const char* nyers_szoveg) {
    TomoritettAdat* t = (TomoritettAdat* )malloc(sizeof(TomoritettAdat));
    if (t == NULL) {
        printf("MALLOC_ERROR: Nem sikerült memóriát foglalni.");
        return NULL;
    }

    int blocks = 0;
    int i = 0;
    RleBlokk* r = NULL;

    while (nyers_szoveg[i] != '\0') {
        char ch = nyers_szoveg[i];

        if (blocks == 0 || ch != r[blocks - 1].karakter) {
            RleBlokk* temp =
                (RleBlokk* )realloc(r, sizeof(RleBlokk) * (blocks + 1));
            if (temp == NULL) {
                printf("MALLOC_ERROR: Nem sikerült memóriát foglalni.");
                free(r);
                free(t);
                return NULL;
            }

            r = temp;
            r[blocks].karakter = ch;
            r[blocks].darabszam = 1;
            blocks++;
        } else {
            r[blocks - 1].darabszam++;
        }

        i++;
    }

    t->blokkok = r;
    t->blokkok_szama = blocks;
    t->checksum = checksum(t);

    return t;
}

char* kitomorit(const TomoritettAdat* adat) {
    size_t capacity = 16;
    size_t length = 0;

    char* buffer = (char* )malloc(capacity);
    if (buffer == NULL) {
        printf("MALLOC_ERROR: Nem sikerült memóriát foglalni.\n");
        return NULL;
    }

    const RleBlokk* end = adat->blokkok + adat->blokkok_szama;
    for (const RleBlokk* p = adat->blokkok; p < end; p++) {
        char ch = p->karakter;
        int db = p->darabszam;

        for (int i = 0; i < db; i++) {
            if (length + 1 >= capacity) {
                capacity *= 2;
                char* temp = (char* )realloc(buffer, capacity);
                if (temp == NULL) {
                    printf("REALLOC_ERROR: Nem sikerült több memóriát foglalni.\n");
                    free(buffer);
                    return NULL;
                }
                buffer = temp;
            }
            buffer[length++] = (char)ch;
        }
    }

    buffer[length] = '\0';

    char* temp = (char* )realloc(buffer, length + 1);
    if (temp == NULL) {
        printf("REALLOC_ERROR: Nem sikerült több memóriát foglalni.\n");
        free(buffer);
        return NULL;
    }

    return temp;
}

void statisztika(const char* fileName1, const char* fileName2, const char* input, const char* output) {
    long tomoritett = meret(fileName2);
    long eredeti = meret(fileName1);

    double compression = ((double)tomoritett / (double)eredeti) * 100;
    printf("[STATS] A tömörítési ráta: %.2f%%!\n", compression);

    if (strcmp(input, output) == 0) {
        printf("[STATS] A két szöveg (beolvasott és kitömörített) teljesen megegyezik!\n");
    } else {
        printf("[STATS] A két szöveg (beolvasott és kitömörített) eltérő: HIBÁS!\n");
    }
}