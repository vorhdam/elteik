#include "rle.h"
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

char* beolvas(const char* fileName) {
    FILE* file = fopen(fileName, "rb");
    if (file == NULL) {
        printf("FOPEN_ERROR: Nem létezik ilyen fájl.\n");
        return NULL;
    }

    size_t capacity = 16;
    size_t length = 0;

    char* buffer = (char* )malloc(capacity);
    if (buffer == NULL) {
        printf("MALLOC_ERROR: Nem sikerült memóriát foglalni.\n");
        fclose(file);
        return NULL;
    }

    int ch;
    while ((ch = fgetc(file)) != EOF) {
        if (length + 1 >= capacity) {
            capacity *= 2;
            char* temp = (char* )realloc(buffer, capacity);
            if (temp == NULL) {
                printf("REALLOC_ERROR: Nem sikerült több memóriát foglalni.\n");
                free(buffer);
                fclose(file);
                return NULL;
            }
            buffer = temp;
        }
        buffer[length++] = (char)ch;
    }

    fclose(file);
    buffer[length] = '\0';

    char* temp = (char* )realloc(buffer, length + 1);
    if (temp == NULL) {
        printf("REALLOC_ERROR: Nem sikerült több memóriát foglalni.\n");
        free(buffer);
        return NULL;
    }

    return temp;
}

void mentes(const char* fileName, const TomoritettAdat* t) {
    FILE* fout = fopen(fileName, "w");
    fprintf(fout, "HEADER: %d;CS:%u\n", t->blokkok_szama, t->checksum);

    const RleBlokk* end = t->blokkok + t->blokkok_szama;
    for (const RleBlokk* p = t->blokkok; p < end; p++) {
        fprintf(fout, "%d;%d\n", (int)(p->karakter), p->darabszam);
    }

    fclose(fout);
}

TomoritettAdat* betoltes(const char* fileName) {
    TomoritettAdat* t = (TomoritettAdat* )malloc(sizeof(TomoritettAdat));
    if (t == NULL) {
        printf("MALLOC_ERROR: Nem sikerült memóriát foglalni.");
        return NULL;
    }

    FILE* file = fopen(fileName, "r");
    if (file == NULL) {
        printf("FOPEN_ERROR: Nem létezik ilyen fájl.\n");
        return NULL;
    }

    int header;
    int cs;
    fscanf(file, "HEADER: %u;CS:%u", &header, &cs);
    
    RleBlokk* r = (RleBlokk*)malloc(sizeof(RleBlokk) * header);
    for(int i = 0; i < header; i++) {
        int ascii;
        int db;
        fscanf(file, "%u;%u", &ascii, &db);

        r[i].karakter = (char)ascii;
        r[i].darabszam = db;
    }

    fclose(file);

    t->blokkok_szama = header;
    t->checksum = cs;
    t->blokkok = r;

    if (checksum(t) != cs) {
        printf("CHECKSUM_ERROR: A fájl módosítva lett.\n");
        free(t->blokkok);
        free(t);
        return NULL;
    }

    return t;
}

long meret(const char* fileName) {
    FILE* file = fopen(fileName, "a");
    if (file == NULL) {
        printf("FOPEN_ERROR: Nem létezik ilyen fájl.\n");
        return 0;
    }

    fseek(file, 0, SEEK_END);
    long size = ftell(file);
    fclose(file);
    
    return size;
}