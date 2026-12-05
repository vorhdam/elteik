#include <stdio.h>
#include <stdlib.h>
#include "shared.h"
#include "safeio.h"

int* dyn_task(int* counter) {
    int* numbers = NULL;

    int i = 0;
    int num;

    while(scanf("%d", &num) == 1) {
        if (i % GROW == 0) {
            int* temp = (int*)realloc(numbers, (i + GROW) * sizeof(int));
            if (temp == NULL) {
                printf("REALLOC ERROR");
                *counter = i;
                return numbers;
            }
            numbers = temp;
        }
        numbers[i] = num;
        i++;
    }
    clear_stream();

    *counter = i;
    return numbers;
}

int main() {
    printf("Kérek egy szöveget: ");
    char * str = stringin();

    printf("Az eltárolt string: %s\n", str);
    free(str);

    int n;
    int* nums = dyn_task(&n);
    printf("A beolvasott számok száma: %d\n", n);
    free(nums);

    nums = dyn_task(&n);
    printf("A második számok száma: %d\n", n);
    free(nums);

    return 0;
}