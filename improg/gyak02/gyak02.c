#include <stdio.h>
#include <stdbool.h>
#include <limits.h>

int main()
{
    int i; // Ha const akkor nem lehet változtatni
    printf("i = %d\n", i);

    printf("i = ");
    scanf("%d", &i);

    if (i % 2 == 0) {
        printf("i: páros\n");
    }
    else {
        printf("i: páratlan\n");
    }

    int j = 0;

    while (j % 2 != 1) {
        printf("j = ");
        scanf("%d", &j);
    }

    /*
        k-n teszteltem:
        valós számnál lefele kerekít
        karakternél az ASCII kódját adja vissza
        boolnál: false = 0, true = 1
        string incompatible pointer to integer conversion
    */
    int k = true;
    printf("%d\n", k);

    const int a = 3;
    const int b = 6;
    double average = ((double)a + (double)b) / 2;
    printf("%f\n", average);

    for (double q = 0; q <= 1; q+= 0.1) {
        printf("%.1f\n", q);
    }

    // overflow ha túl megyünk
    int max = INT_MAX;
    int min = INT_MIN;
    printf("max = %d\n", max);
    printf("min = %d\n", min);

    return 0;
}