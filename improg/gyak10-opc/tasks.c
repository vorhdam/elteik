#include "safeio.h"
#include <stdlib.h>
#include <stdio.h>
#include "shared.h"

void task1(char** str) {
    printf("Kérek egy szöveget: ");
    *str = stringin();
    printf("Az eltárolt string: %s\n", *str);
    free(*str);
}

void task2(char* words[]) {
    for(int i = 0; i < 5; i++) {
        printf("Add meg a(z) %d. szót: ", i + 1);
        words[i] = stringin();
    }

    printf("\nA szavak fordított sorrendben:\n");
    for (int i = 4; i >= 0; i--) {
        printf("%s\n", words[i]);
    }
}

int* read_nums(int* counter) {
    int* numbers = NULL;
    int i = 0;
    int num;

    printf("Add meg a(z) %d. számot: ", i + 1);
    while(scanf("%d", &num) == 1) {
        if (i % GROW == 0) {
            int* temp = (int*)realloc(numbers, (i + GROW) * sizeof(int));
            if (temp == NULL) {
                printf("REALLOC ERROR\n");
                free(numbers);
                *counter = 0;
                clear_stream();
                return NULL;
            }
            numbers = temp;
        }
        numbers[i] = num;
        i++;
        printf("Add meg a(z) %d. számot: ", i + 1);
    }
    clear_stream();

    *counter = i;
    return numbers;
}

void task3(int** numbers, int* count) {
    *numbers = read_nums(count);

    printf("A megadott számok fordított sorrendben:\n");
    for (int i = *count - 1; i >= 0; i--) {
        printf("%d ", (*numbers)[i]);
    }

    printf("\n");
    free(*numbers);
}