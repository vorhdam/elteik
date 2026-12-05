#include <stdio.h>
#include <stdlib.h>
#include <math.h>
#include <time.h>

#define N 100

void task3(int argc, char *argv[])
{
    int n = atoi(argv[1]);

    for (int i = 0; i <= n; i++)
    {
        printf("%d\n", (int)pow((double)n, i));
    }
}

void task4(double arr[], size_t n)
{
    srand(time(NULL));
    int db = 0;

    for (int i = 0; i < n; i++)
    {
        arr[i] = (double)rand() / (double)RAND_MAX * 100.0;
        if (arr[i] > 50.0)
            db++;
    }

    printf("%d\n", db);
}

void task5(double arr[], size_t n, int *negative, int *pozitive, int *nulla)
{
    srand(time(NULL));

    for (int i = 0; i < n; i++)
    {
        double halfRand = (double)(RAND_MAX / 2);
        arr[i] = ((double)rand() - halfRand) / halfRand;
        if (arr[i] < 0)
            (*negative)++;
        else if (arr[i] > 0)
            (*pozitive)++;
        else
            (*nulla)++;
    }
}

void task6(int arr[], size_t n)
{
    for (int i = 0; i < (int)(n/2); i++)
    {
        arr[i] = arr[i] + arr[n - i - 1];
        arr[n - i - 1] = arr[i] - arr[n - i - 1];
        arr[i] = arr[i] - arr[n - i - 1];
    }

    for (int i = 0; i < n; i++)
    {
        printf("%d ", arr[i]);
    }
    printf("\n");
}

void task7() {
    int n;
    printf("Add meg hány elemű tömböd van: ");
    scanf("%d", &n);

    int arr[n];
    for(int i = 0; i < n; i++) {
        printf("A tömb %d. eleme: ", i+1);
        scanf("%d", &arr[i]);
    }

    printf("Elemek száma: %d\n", n);
    printf("Az elemek: ");
    for (int i = 0; i < n; i++)
    {
        printf("%d ", arr[i]);
    }
    printf("\n");
}

int main(int argc, char *argv[])
{
    if (argc < 2) return -1;

    int pozitive = 0;
    int negative = 0;
    int nulla = 0;

    double arr[N];
    int arr2[6] = {1, 2, 3, 4, 5, 6};

    task5(arr, N, &negative, &pozitive, &nulla);

    printf("pozitív: %d\nnegatív: %d\nnulla: %d\n", pozitive, negative, nulla);

    return 0;
}