#include <stdio.h>
#include <string.h>
#include <ctype.h>
#include "safeio.h"
#include "shell.h"

void task1() {
    char str[BUFFER];

    printf("Kérek egy szöveget: ");
    read_string(str);

    int words = 1;
    for (int i = 0; i < strlen(str); i++) {
        if (str[i] == ' ') words++;
    }

    printf("string: %s\nméret: %lu\nszavak: %d\n", str, strlen(str), words);
}

void task2() {
    char str1[BUFFER];
    char str2[BUFFER];

    printf("Kérem az egyik szöveget: ");
    read_string(str1);
    printf("Kérem a másik szöveget: ");
    read_string(str2);

    int a = strcmp(str1, str2);
    
    if (a == 0) {
        printf("A két szöveg azonos.\n");
    } else {
        printf("A két szöveg eltérő.\n");
    }
};

void task3() {
    char str1[BUFFER];
    char str2[BUFFER];

    printf("Kérem a szöveget: ");
    read_string(str1);

    strcpy(str2, str1);
    printf("%s\n", str2);
};

void task4() {};

void task5() {
    FILE *fin;

    char fn[] = "autok.txt";  // read-write

    fin = fopen(fn, "r");
    if (fin == NULL) {
        printf("Nem található az állomány: %s\n", fn);
        return;
    }

    char rows[BUFFER];
    while (fgets(rows, BUFFER, fin)) {
        for(int i = 0; i < strlen(rows); i++) {
            rows[i] = toupper(rows[i]);
        }
        printf("%s", rows);
    }

    fclose(fin);
};

void task6() {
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

    char rows[BUFFER];
    while (fgets(rows, BUFFER, fin)) {
        for(int i = 0; i < strlen(rows); i++) {
            rows[i] = toupper(rows[i]);
        }
        fprintf(fout, "%s", rows);
    }

    fclose(fin);
    fclose(fout);
};