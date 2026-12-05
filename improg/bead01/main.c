#include "fileop.h"
#include "rle.h"
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

int main(int argc, char* argv[]) {
    if (argc < 2) {
        printf("A helyes használat: %s <fájlnév>\n", argv[0]);
        return -1;
    }

    // Archívum nevének meghatározása.

    size_t len = strlen(argv[1]) + strlen(".archive") + 1;
    char* archive = malloc(len);
    if (archive == NULL) {
        printf("ARCHIVE_ERROR: Nem sikerült memóriát foglalni.");
        return -1;
    }

    strcpy(archive, argv[1]);
    char* dot = strrchr(archive, '.');
    strcpy(dot, ".archive");

    // Beolvasás, tömörítés, mentés, felszabadítások.

    char* input = beolvas(argv[1]);
    if (input == NULL) { 
        free(archive); 
        return -1; 
    }
    printf("A beolvasott adat:\n%s\n", input);

    TomoritettAdat* t = tomorit(input);
    if (t == NULL) { 
        free(input); 
        free(archive); 
        return -1; 
    }

    mentes(archive, t);

    free(t->blokkok);
    free(t);

    // Betöltés, kitömörítés, statisztika.

    t = betoltes(archive);
    if (t == NULL) {
        free(archive); 
        return -1; 
    }

    char* output = kitomorit(t);
    if (t == NULL) {
        free(t->blokkok);
        free(t);
        free(archive);
        return -1; 
    }
    printf("A kitömörített adat:\n%s\n", output);
    statisztika(argv[1], archive, input, output);

    // Végső felszabadítás.

    free(t->blokkok);
    free(t);
    free(input);
    free(output);
    free(archive);

    return 0;
}