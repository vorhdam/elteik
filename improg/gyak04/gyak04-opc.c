#include <stdio.h>
#include <stdlib.h>
#include <time.h>

int getTarget() {
    char difficulty;
    printf("Adj meg egy nehézséget (e/m/h): ");
    difficulty = getchar();

    switch (difficulty) {
        case 'e': return 10;
        case 'm': return 100;
        case 'h': return 1000;
        default: return 10;
    }
}

char * evaluate(int tries) {
    if (tries < 5) return "Ügyes voltál!\n";
    if (tries < 10) return "Egész jó!\n";
    if (tries < 15) return "Nem rossz!\n";
    return "Csak összejött!\n";
}

void guessing() {
    int max = getTarget();
    
    srand(time(NULL));
    int random = rand() % max + 1;
    
    int guess;
    int tries = 0;

    while (guess != random) {
        tries++;
        printf("Adj meg egy számot: ");
        scanf("%d", &guess);

        (guess == random) ? printf("%s", evaluate(tries)) : (
            (guess < random) ? printf("Nagyobb\n") : printf("Kisebb\n")
        );        
    }
}

int main() {
    guessing();
    return 0;
}