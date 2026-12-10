#include "asteroid.h"
#include <stdlib.h>
#include <stdio.h>
#include <time.h>
#include "terminal_draw.h"

int generateRandom(int max) {
    return rand() % max;
}

Asteroids* init_asteroids(int maxWidth, int maxHeight) {
    Asteroids* a = (Asteroids*)malloc(sizeof(Asteroids));
    if (a == NULL) {
        printf("MALLOC_ERROR: Nem tudtunk memóriát foglalni.");
        return NULL;
    }

    a->count = 25;

    Asteroid* asteroids = (Asteroid*)malloc(sizeof(Asteroid) * a->count);
    if (asteroids == NULL) {
        printf("MALLOC_ERROR: Nem tudtunk memóriát foglalni.");
        return NULL;
    }

    for(int i = 0; i < a->count; i++) {
        asteroids[i].position.x = generateRandom(maxWidth);
        asteroids[i].position.y = generateRandom(maxHeight);
        asteroids[i].v = generateRandom(3) + 1;
        asteroids[i].c = '@';
    }

    a->asteroids = asteroids;

    return a;
}

void move_draw_asteroids(Asteroids* asteroids, int maxWidth, int maxHeight) {
    Asteroid* a = asteroids->asteroids;
    for(int i = 0; i < asteroids->count; i++) {
        if ((a[i].position.y + a[i].v) > maxHeight) {
            a[i].position.x = generateRandom(maxWidth);
            a[i].position.y = 0;
        } else {
            a[i].position.y += a[i].v;
        }
        draw_char(a[i].position.x, a[i].position.y, a[i].c, WHITE);
    }
}

void destroy_asteroids(Asteroids* asteroids) {
    free(asteroids->asteroids);
    free(asteroids);
}