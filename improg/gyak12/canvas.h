#ifndef CANVAS_H
#define CANVAS_H
#include "colors.h"

typedef struct Canvas {
    int width;
    int height;
    color_e** pixels;
} canvas;

typedef struct Coord {
    int x;
    int y;
} coord;

typedef struct Rectangle {
    coord topLeft;
    coord bottomRight;
    color_e color;
} rect;

canvas* canvas_init(int width, int height, color_e background);
void canvas_clear(canvas* c);
void canvas_print(canvas* c);
void canvas_fill(canvas* c, rect* r);
canvas* canvas_load_from_file(char * fileName);

#endif