#include <stdio.h>
#include "tasks.h"

int main(int argc, char *argv[]) {
    char n;
    if (argc > 1) {
        n = *argv[1];
    } else {
        printf("Add meg hanyadik feladatotra vagy kíváncsi: ");
        scanf("%c", &n);
    }

    switch (n) {
        case '1':
            task1();
            break;
        case '2':
            task2();
            break;
        case '3':
            task3();
            break;
        case '4':
            task4();
            break;
        case '5':
            task5();
            break;
        case '6':
            task6();
            break;
        default:
            printf("Nincs ilyen feladat");
            break;
    }

    return 0;
}