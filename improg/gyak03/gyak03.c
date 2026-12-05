#include <stdio.h>
#include <ctype.h>
#include <math.h>

void task1()
{
    int i = 5;
    int j = ++i;
    printf("prefix: %d\n", j);

    i = 5;
    j = i++;
    printf("postfix: %d\n", j);
}

void task2()
{
    while (true)
    {
        char ch;
        printf("adj meg egy karaktert (vagy 0-t): ");

        do
        {
            ch = getchar();
        } while (isspace(ch));

        if (ch == '0')
            break;

        if (ch == toupper(ch))
        {
            printf("%c\n", tolower(ch));
        }
        else
        {
            printf("%c\n", toupper(ch));
        }
    }
}

void task3()
{
    int a, b;

    printf("add meg az egyik számot: ");
    scanf("%d", &a);

    printf("add meg a másik számot: ");
    scanf("%d", &b);

    printf("a + b = %d\n", a + b);
    printf("a - b = %d\n", a - b);
    printf("a * b = %d\n", a * b);
    printf("a / b = %.2f\n", (double)a / (double)b);
}

void task4()
{
    int r;

    printf("add meg a kör sugarát: ");
    scanf("%d", &r);

    printf("kör átmérője: %d\n", 2 * r);
    printf("kör átmérője: %.2f\n", 2 * r * M_PI);
    printf("kör átmérője: %.2f\n", r * r * M_PI);
}

void task5()
{
    int date;

    printf("add meg egy dátumot: ");
    scanf("%d", &date);

    int year = date / 10000;
    int month = (date % 10000) / 100;
    int day = date % 100;

    printf("%d-%d-%d\n", year, month, day);
}

void task7()
{
    int a, b;

    printf("add meg az egyik számot: ");
    scanf("%d", &a);

    printf("add meg a másik számot: ");
    scanf("%d", &b);

    a = a + b;
    b = a - b;
    a = a - b;

    printf("a: %d, b: %d\n", a, b);
}

void opt1()
{
    int a, b, c;

    printf("add meg a háromszög \'a\' oldalát: ");
    scanf("%d", &a);

    printf("add meg a háromszög \'b\' oldalát: ");
    scanf("%d", &b);

    printf("add meg a háromszög \'c\' oldalát: ");
    scanf("%d", &c);

    // megnézzük, hogy szerkeszthető ÉS egyenlőszárú
    if ((a == b || a == c || b == c) && ((a + b) > c && (a + c) > b && (b + c) > a))
    {
        double s = (a + b + c) / 2;
        double t = sqrt(s * (s - a) * (s - b) * (s - c));

        printf("kerület: %d\n", a + b + c);
        printf("terület: %.2f\n", t);
    }
}

void opt2()
{
    int a, b;

    printf("add meg a téglalap \'a\' oldalát: ");
    scanf("%d", &a);

    printf("add meg a téglalap \'b\' oldalát: ");
    scanf("%d", &b);

    printf("a téglalap kerülete: %d\n", 2 * (a + b));
    printf("a téglalap területe: %d\n", a * b);
}

void opt3()
{
    int a, b;

    printf("add meg az egyik számot: ");
    scanf("%d", &a);

    printf("add meg a másik számot: ");
    scanf("%d", &b);

    printf("a^b: %d\n", (int)pow(a, b));
    printf("b^a: %d\n", (int)pow(b, a));
}

int main()
{
    opt3();
    return 0;
}
