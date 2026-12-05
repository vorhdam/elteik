#include <stdlib.h>
#include <stdio.h>
#include "shared.h"
#include "student.h"

void s_array_init(int s_id[], double s_avg[], short int s_age[]) {
    for (int i = 0; i < STUD_CNT; i++) {
        s_id[i] = i+1;
        s_avg[i] = (double)rand() / (double)RAND_MAX * 100.0;
        s_age[i] = rand() % 7 + 18;
    }
}

void print_student(student s) {
    printf("ID: %d, Kor: %d, Átlag: %.2f\n", s.id, s.age, s.avg);
}

student* student_init(int id) {
    student* s = (student*)malloc(sizeof(student));
    if (s == NULL) { printf("Malloc Error!\n"); return NULL; }

    s->id = id;
    s->avg = (double)rand() / (double)RAND_MAX * 100.0;
    s->age = rand() % 7 + 18;

    return s;
}

void student_free(student* s_arr[]) {
    for (int i = 0; i < STUD_CNT; i++) {
        free(s_arr[i]);
    }
}