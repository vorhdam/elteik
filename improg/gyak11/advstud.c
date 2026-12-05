#include <stdlib.h>
#include <stdio.h>
#include "shared.h"
#include "advstud.h"

void as_print(advstud* s) {
    char* degree = "---";
    switch (s->degree) {
        case BSc: 
            degree = "BSc";
            printf("ID: %d, Kor: %d, Típus: %s, Átlag: %.2f, ", s->id, s->age, degree, s->avg);
            printf("Kurzusok: %d\n", s->data.courses);
            break;
        case MSc: 
            degree = "MSc";
            printf("ID: %d, Kor: %d, Típus: %s, Átlag: %.2f, ", s->id, s->age, degree, s->avg);
            printf("Kreditindex: %.2lf\n", s->data.ci);
            break;
        case PhD: 
            degree = "PhD";
            printf("ID: %d, Kor: %d, Típus: %s, Átlag: %.2f, ", s->id, s->age, degree, s->avg);
            printf("Impakt: %.2lf, Erdős: %u\n", s->data.pub.imp, s->data.pub.erdos);
            break;
    }
}

advstud* as_init(int id, enum SType _degree) {
    advstud* s = (advstud*)malloc(sizeof(advstud));
    if (s == NULL) { printf("Malloc Error!\n"); return NULL; }

    s->id = id;
    s->avg = (double)rand() / (double)RAND_MAX * 100.0;
    s->age = rand() % 7 + 18;
    s->degree = _degree;

    if (_degree == BSc) s->data.courses = rand() % 3 + 3;
    if (_degree == MSc) s->data.ci = (double)rand() / (double)RAND_MAX * 5.0;
    if (_degree == PhD) {
        s->data.pub.imp = (double)rand() / (double)RAND_MAX * 25.0;
        s->data.pub.erdos = rand() % 50 + 1;
    }

    return s;
}

void as_free(advstud* s_arr[]) {
    for (int i = 0; i < STUD_CNT; i++) {
        free(s_arr[i]);
    }
}