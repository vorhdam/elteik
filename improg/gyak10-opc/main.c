#include "tasks.h"

int main() {
    char * str;
    task1(&str);

    char * words[5];
    task2(words);

    int* nums;
    int count;
    task3(&nums, &count);
    task3(&nums, &count);

    return 0;
}