#include <stdio.h>
#include <string.h>
#include "safeio.h"
#include "shell.h"

#define BUFFER256 256

void file(void)
{
    FILE *fin;
    FILE *fout;

    char fn[] = "autok.txt";  // read-write
    char *fn2 = "autok2.txt"; // readonly

    fin = fopen(fn, "r");
    if (fin == NULL) {
        printf("Nem található az állomány: %s\n", fn);
        return;
    }

    fout = fopen(fn2, "a");

    char rows[BUFFER256];
    while (fgets(rows, BUFFER256, fin)) {
        // todo
        fprintf(fout, "%s", rows);
    }

    fclose(fin);
    fclose(fout);
}

int main() {
    char str[BUFFER];

    printf("Kérek egy szöveget: ");
    read_string(str);
    printf("string: %s\nméret: %lu\n", str, strlen(str));

    printf("Kérek egy szöveget: ");
    read_string(str);
    printf("string: %s\nméret: %lu\n", str, strlen(str));

    file();

    return 0;
}