#include <stdlib.h>
#include <stdio.h>
#include "utils.h"
#include "canvas.h"

int main(int argc, char *argv[]) {
    if (argc == 1 || argc == 3 || argc > 4) {
        printf("A helyes használat:\n\n");
        printf("./main.out <fajlnev>\n");
        printf("./main.out <szelesseg> <magassag> <hatterszin>\n");
        return -1;
    }

    if (argc == 2) {
        canvas* c = canvas_load_from_file(argv[1]);
        canvas_print(c);
        free(c);
        return 0;
    }

    if (argc == 4) {
        int width = atoi(argv[1]);
        int height = atoi(argv[2]);
        color_e background = color_converter(argv[3]);

        canvas* c = canvas_init(width, height, background);
        canvas_print(c);
        free(c);
        return 0;
    }

    printf("Ismeretlen hiba.");
    return -1;
}