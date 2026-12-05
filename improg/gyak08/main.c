#include <stdio.h>
#include "mcu.h"

char *g = "global";

int main()
{
    char *n = "main-local";
    printf("%s\t%s\n", g, n);
    g = "main-global";
    printf("%s\t%s\n", g, n);

    task8();
    printf("%s\t%s\n", g, n);

    int* cp = task8c();
    for(int i = 0; i < 10; i++) {
        task8b();
        task8c();
    }

    printf("Task 8 meghívás száma: %d\n", *cp);

    return 0;
}