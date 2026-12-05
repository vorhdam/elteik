#include <stdio.h>

int main() {
    /*
        Ez a 3 ugyanazt jelenti:
        int* p;
        int * p;
        int *p;
    */

    int i = 3;
    printf("az i változó címe: %p\naz i változó értéke: %d\n", &i, i);
    int *p = &i;
    printf("a p változó címe: %p\na p változó értéke: %p\n", &p, p);
    printf("a p által hivatkozott cím: %p\nannak a területnek az értéke: %d\n", p, *p);

    printf("\n\n");

    // Ha így csinálod akkor q pointer lesz, r viszont nem: int* q, r = &i;
    // Ha így akkor q nem arra hivatkozik amire kéne: int *q, *r = &i;
    int *q = &i;
    int *r = &i;
    printf("a q változó címe: %p\na q változó értéke: %p\n", &q, q);
    printf("a r változó címe: %p\na r változó értéke: %p\n", &r, r);

    printf("\n\n");

    i++;
    printf("Az i direkt módosítása\n");
    printf("az i változó címe: %p\naz i változó értéke: %d\n", &i, i);
    printf("a p változó címe: %p\na p változó értéke: %p\n", &p, p);
    printf("a p által hivatkozott cím: %p\nannak a területnek az értéke: %d\n", p, *p);

    printf("\n\n");

    (*p)++;
    printf("Az i indirekt módosítása\n");
    printf("az i változó címe: %p és az i változó értéke: %d\n", &i, i);
    printf("a p változó címe: %p és a p változó értéke: %p\n", &p, p);
    printf("a p által hivatkozott cím: %p és annak a területnek az értéke: %d\n", p, *p);

    printf("\n\n");

    p++; // p értéke növekszik (ez típushiba)
    printf("az i változó címe: %p és az i változó értéke: %d\n", &i, i);
    printf("a p változó címe: %p és a p változó értéke: %p\n", &p, p);
    printf("a p által hivatkozott cím: %p és annak a területnek az értéke: %d\n", p, *p);

    printf("\n\n");

    (*p)++; // p értéke növekszik
    printf("az i változó címe: %p és az i változó értéke: %d\n", &i, i);
    printf("a p változó címe: %p és a p változó értéke: %p\n", &p, p);
    printf("a p által hivatkozott cím: %p és annak a területnek az értéke: %d\n", p, *p);

    return 0;
}