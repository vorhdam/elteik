#include <stdio.h>
#include <stdlib.h>

#define N 4
#define M 6

void multiplication_table(int matrix[][M], size_t n) {
    for(size_t r = 0; r < n; r++) {
        for(size_t c = 0; c < M; c++) {
            matrix[r][c] = (r+1) * (c+1);
        }
    }
};

void print2d(int matrix[N][M]) {
    for(size_t r = 0; r < N; r++) {
        for(size_t c = 0; c < M; c++) {
            printf("%zu * %zu = %d\t", r+1, c+1, matrix[r][c]);
        }
        printf("\n");
    }
    printf("\n");
};

void summer(int n, int* psum) {
    *psum = 0;
    for(int i = 0; i <= n; i++) {
        *psum += i;
    }
}

int main(int argc, char *argv[]) {
    printf("Külső argumentumok száma: %d\n", argc);
    printf("Az első paraméter: %s\n", argv[0]);

    int num;
    if (argc > 1) {
        num = atoi(argv[1]);
        printf("A kapott szám: %d\n", num);
    } else {
        printf("Kevés bemeneti adat.\n");
        return -1;
    }

    int matrix[N][M];
    multiplication_table(matrix, N);
    print2d(matrix);

    int n = 5;
    int sum;
    summer(n, &sum);
    printf("A számok összege 1-től %d-ig: %d\n", n, sum);

    return 0;
}