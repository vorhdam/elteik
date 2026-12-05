#include <stdio.h>

int arr_sum( int *array, size_t n ) {
    // size_t n = (sizeof(array) / sizeof(array[0])); <= A pointer mérete
    printf("A tömb mérete: %lu\n", n);

    int sum = 0;

    for (int i = 0; i < n; i++) {
        sum += array[i];
    }

    return sum;
}

int arr_avg (int *array, int *end) { // [array end)
    int sum = 0;
    for (int *pi = array; pi < end; pi++) {
        sum += *pi;
    }
    return sum / (end - array);
}

// ez így nem jó -> lokális változó
int *local_point () {
    int local = 7;
    int *p = &local;
    return p;
}

int main() {
    int *pi = local_point();

    int j = 12;
    int *p1 = &j;
    int *p2 = p1; // értékre mutat
    int **p3 = &p1; // címre mutat

    printf("eredeti j = %d\n", j);
    printf("p2 inc j = %d\n", ++(*p2));
    printf("p3 inc j = %d\n", ++(**p3));

    void *pg = &pg; // eltárolom a saját címemet ahhh pointer
    printf("A pg címe %p és értéke %p\n", &pg, pg);

    // A pointer 8 bájtos
    printf("Short int pointer: %lu bajt\n", sizeof(short int*));
    printf("Int pointer: %lu bajt\n", sizeof(int*));
    printf("Long int pointer: %lu bajt\n", sizeof(long int*));
    printf("Double pointer: %lu bajt\n", sizeof(double*));

    int array[] = {1, 2, 3, 4, 5, 1, 2, 3, 4, 5};
    size_t n = (sizeof(array) / sizeof(array[0]));
    printf("A tömb elemeinek összege: %d\n", arr_sum(array, n));
    printf("A tömb elemeinek összege: %d\n", arr_avg(array, array+n));

    int *pN = NULL;
    if (pN != NULL) {
        // todo
    } else {
        printf("null pointer\n");
    }

    printf("A kapott tárolandó érték: %d\n", *pi);

    return 0;
}