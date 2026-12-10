#ifndef ASTEROID_H
#define ASTEROID_H

typedef struct {
    struct {
        int x;
        int y;
    } position;
    int v;
    char c;
} Asteroid;

typedef struct {
    int count;
    Asteroid* asteroids;
} Asteroids;

Asteroids* init_asteroids(int maxWidth, int maxHeight);
void move_draw_asteroids(Asteroids* asteroids, int maxWidth, int maxHeight);
void destroy_asteroids(Asteroids *asteroids);

#endif