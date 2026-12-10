#include "falcon.h"
#include "keyboard_listener.h"
#include "terminal_draw.h"
#include "asteroid.h"
#include <stdlib.h>
#include <stdio.h>
#include <time.h>

int main() {
    srand(time(NULL));

    Action *action = malloc(sizeof(Action));
    if (action == NULL) {
        printf("MALLOC_ERROR: Nem tudtunk memóriát foglalni.");
        return -1;
    }
    start_keyboard_listener_async(action);

    int width;
    int height;
    get_screen_size(&width, &height);

    Ship ship = {{(width / 2) - 2, height}};
    Asteroids* asteroids = init_asteroids(width, height);

    while (*action != QUIT) {
        clear_screen();
        move_draw_asteroids(asteroids, width, height);
        draw_mfalcon(&ship);
        move_ship(&ship, action, width);
        sleep_ms(50);
    }

    destroy_asteroids(asteroids);

    return 0;
}