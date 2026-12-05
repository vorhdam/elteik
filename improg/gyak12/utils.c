#include <string.h>
#include "colors.h"

color_e color_converter(char* color) {
    if (strcmp(color,"black") == 0) return COLOR_BLACK;
    if (strcmp(color,"blue") == 0) return COLOR_BLUE;
    if (strcmp(color,"red") == 0) return COLOR_RED;
    if (strcmp(color,"magenta") == 0) return COLOR_MAGENTA;
    if (strcmp(color,"green") == 0) return COLOR_GREEN;
    if (strcmp(color,"cyan") == 0) return COLOR_CYAN;
    if (strcmp(color,"yellow") == 0) return COLOR_YELLOW;
    if (strcmp(color,"white") == 0) return COLOR_WHITE;
    return COLOR_BLACK;
}