#include <stdio.h>
#include <stdbool.h>

int main() {
    printf("\n\n1. feladat:\n");
    int szam;
    printf("gondolj egy számra: ");
    scanf("%d", &szam);
    if (szam < 0) { 
        printf("A szám negatív"); 
    } else if (szam > 0) {
        printf("A szám pozitív"); 
    } else {
        printf("A szám nulla"); 
    }

    printf("\n\n2. feladat:\n");
    printf("\"Hello\"\n\"World\"");

    printf("\n\n4. feladat:\n");
    int osztando;
    printf("egy osztandó szám: ");
    scanf("%d", &osztando);

    printf("[ ");
    for(int i = 1; i <= osztando; i++) {
        if (osztando % i == 0) printf("%d ", i);
    }
    printf("]");
    

    printf("\n\n6. feladat:\n");
    for(int i = 1; i <= 10; i++) {
        for (int j = 1; j <= 10; j++) {
            printf("%d\t", i*j);
        }
        printf("\n");
    }

    printf("\n\n7. feladat:\n");
    for(int i = 1; i <= 10; i++) {
        for (int j = 1; j <= 10; j++) {
            (i + j) % 2 ? printf("[]") : printf("  ");
        }
        printf("\n");
    }

    printf("\n\n8. feladat:\n");
    // int, long int, unsigned int, unsigned long int, char, bool, float, double, long double
    int byte;
    printf("int:%zu\n", sizeof((int)byte));
    printf("long int:%zu\n", sizeof((long int)byte));
    printf("unsigned int:%zu\n", sizeof((unsigned int)byte));
    printf("unsigned long int:%zu\n", sizeof((unsigned long int)byte));
    printf("char:%zu\n", sizeof((char)byte));
    printf("bool:%zu\n", sizeof((bool)byte));
    printf("float:%zu\n", sizeof((float)byte));
    printf("double:%zu\n", sizeof((double)byte));
    printf("long double:%zu\n", sizeof((long double)byte));

    return 0;
}