#include <stdio.h>

int main() {
	int a = 5;
	int b = 6;
	float pi = 3.1415;
	int r;
	char name[10];

	// Kiírjuk a és b szorzatát
	printf("%d * %d = %d\n", a, b, a * b);
	// Kiírjuk a és b osztását
	printf("%d ÷ %d = %.2f\n", a, b, (float)a / b); // ha b = 0, akkor inf (gondolom végtelent??? kapok)

	// Bekérünk egy r értéket (int)
	printf("r = ");
	scanf("%d", &r);

	// Bekérünk egy nevet (string)
	printf("név = ");
	scanf("%s", name);

	// Kiírjuk egy négyzet kerületét, területét
	printf("négyzet kerület = %d, terület = %d\n", 4 * r, r * r);
	// Kiírjuk egy kör kerületét, területét
	printf("kör kerület = %.2f, terület = %.2f\n", 2 * r * pi, r * r * pi);
	// Köszöntjük a nevet!
	printf("Szius %s!\n", name);

	return 0;
}
