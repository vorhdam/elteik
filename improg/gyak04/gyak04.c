#include <stdio.h>
#include <stdlib.h>
#include <time.h>

void op_chain() {
    int a, b, c;
    a = 1; b = 1; c = 1;
    // ternary operator: [ (feltétel) ? igaz : hamis ]
    (a == b && a == c) ? printf("true\n") : printf("false\n");
}

void decrement() {
    for(int i = 10; i >= 0; i--) {
        printf("%d. iteracio\n", i);
    }

    for(unsigned int i = 10; i >= 0; i--) {
        break; // unsigned miatt vegtelen ciklus (csak példa) i nem lehet 0
        printf("%u. iteracio\n", i-1);
    }
}

int dice () {
    return rand() % 6 + 1;
}

void pascalHaromszog() {
    int n;

    printf("n: ");
    scanf("%d", &n);

    long long pascal[100][100];

    for (int i = 0; i < n; i++) {
        for (int space = 0; space < n - i - 1; space++) {
            printf(" ");
        }

        for (int j = 0; j <= i; j++) {
            if (j == 0 || j == i) {
                pascal[i][j] = 1;
            } else {
                pascal[i][j] = pascal[i - 1][j - 1] + pascal[i - 1][j];
            }
            printf("%4lld", pascal[i][j]);
        }
        printf("\n");
    }
}

int main() {
    pascalHaromszog();
    return 0;
}