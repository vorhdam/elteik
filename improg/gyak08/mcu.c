#include <stdio.h>

extern char *g;
static int g2;

void task8() {
    printf("Task 8!\n");
    g = "mcu-global";
}

void task8b( void ) {
    static int counter = 0;
    counter++;
    printf("hanyadik fv hívás: %d\n", counter);
};

int* task8c( void ) {
    static int counter = 0;
    counter++;
    return &counter;
};