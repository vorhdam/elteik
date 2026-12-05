#include "canvas.h"
#include <stdlib.h>
#include <string.h>
#include "utils.h"
#include <stdio.h>

canvas* canvas_init(int width, int height, color_e background) {
    canvas* c = (canvas*)malloc(sizeof(canvas));
    if (c == NULL) { printf("Malloc Error!\n"); return NULL; }

    c->width = width;
    c->height = height;
    c->pixels = (color_e**)malloc(height * sizeof(color_e*));

    for(int i = 0; i < height; i++) {
        c->pixels[i] = (color_e*)malloc(width * sizeof(color_e));
        for(int j = 0; j < width; j++) {
            c->pixels[i][j] = background;
        }
    }

    return c;
};

void canvas_clear(canvas* c) {
    int height = c->height;

    for(int i = 0; i < height; i++) {
        free(c->pixels[i]);
    }
    free(c->pixels);
    free(c);
};

void canvas_print(canvas* c) {
    int height = c->height;
    int width = c->width;

    for(int i = 0; i < height; i++) {
        for(int j = 0; j < width; j++) {
            color_e pixel = c->pixels[i][j];
            print_in_color(pixel);
        }
        printf("\n");
    }
}

void canvas_fill(canvas* c, rect* r) {
    int height = c->height;
    int width = c->width;

    for(int i = 0; i < height; i++) {
        for(int j = 0; j < width; j++) {
            if (i >= r->topLeft.y && i <= r->bottomRight.y && j >= r->topLeft.x && j <= r->bottomRight.x) {
                c->pixels[i][j] = r->color;
            }
        }
    }
}

canvas* canvas_load_from_file(char *fileName) {
    FILE *fin = fopen(fileName, "r");
    if (fin == NULL) {
        printf("Nem található az állomány: %s\n", fileName);
        return NULL;
    }

    char rows[256];
    char *tokens[5];
    
    fgets(rows, sizeof(rows), fin);
    rows[strcspn(rows, "\r\n")] = 0;
    
    char *token = strtok(rows, " ");
    for (int i = 0; i < 3; i++) {
        tokens[i] = token;
        token = strtok(NULL, " ");
    }

    canvas* c = canvas_init(atoi(tokens[0]), atoi(tokens[1]), color_converter(tokens[2]));

    while (fgets(rows, sizeof(rows), fin)) {
        rows[strcspn(rows, "\r\n")] = 0;
        if (strlen(rows) == 0) continue;

        token = strtok(rows, " ");
        for (int j = 0; j < 5; j++) {
            tokens[j] = token;
            token = strtok(NULL, " ");
        }

        rect* r = (rect*)malloc(sizeof(rect));
        
        r->topLeft.x = atoi(tokens[0]);
        r->topLeft.y = atoi(tokens[1]);
        r->bottomRight.x = atoi(tokens[2]);
        r->bottomRight.y = atoi(tokens[3]);
        r->color = color_converter(tokens[4]);

        canvas_fill(c, r);
        free(r);
    }

    fclose(fin);
    return c;
}