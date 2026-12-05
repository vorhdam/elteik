#ifndef RLE_H
#define RLE_H

typedef struct RleBlokk {
    char karakter;          // Az ismétlődő karakter
    int darabszam;          // Hányszor ismétlődik egymás után
} RleBlokk;

typedef struct TomoritettAdat {
    int blokkok_szama;      // A dinamikus tömb aktuális mérete
    unsigned int checksum;  // Az adatintegritást védő ellenőrző összeg
    RleBlokk* blokkok;      // Dinamikusan foglalt tömb a blokkoknak
} TomoritettAdat;

unsigned long long checksum(TomoritettAdat* t);
TomoritettAdat* tomorit(const char* nyers_szoveg);
char* kitomorit(const TomoritettAdat* adat);
void statisztika(const char* fileName1, const char* fileName2, const char* input, const char* output);

#endif