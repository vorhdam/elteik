#include <stdio.h>
#include "swap.h"
#include "max.h"

int main() {
    int a = 10;
    int b = 3;

    printf("a eredeti értéke: %d\n", a);
    printf("b eredeti értéke: %d\n", b);
    printf("\n");

    swap(&a, &b);
    printf("a új értéke: %d\n", a);
    printf("b új értéke: %d\n", b);
    printf("\n");

    int* m = max(&a, &b);
    printf("A nagyobb értékre mutató cím: %p\n", m);
    printf("A nagyobb érték: %d\n", *m);

    return 0;
}