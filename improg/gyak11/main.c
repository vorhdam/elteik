#include <stdio.h>
#include <stdlib.h>
#include <time.h>
#include "shared.h"
#include "student.h"
#include "advstud.h"

int main() {
    srand(time(NULL));

    // 1. fázis
    int s_id[STUD_CNT];
    double s_avg[STUD_CNT];
    short int s_age[STUD_CNT];
    s_array_init(s_id, s_avg, s_age);

    // 2. fázis
    printf("Int: %lu, Double: %lu, Short Int: %lu\n", sizeof(int), sizeof(double), sizeof(short int));
    printf("A struct: %lu, B struct: %lu, C struct: %lu\n", sizeof(struct Student_A), sizeof(struct Student_B), sizeof(struct Student_C));

    student simple_DB[STUD_CNT];
    simple_DB[0].id = 1;
    simple_DB[0].avg = 95.5;
    simple_DB[0].age = 19;

    student stud2;
    stud2.id = 2;
    stud2.avg = 82.5;
    stud2.age = 20;
    simple_DB[1] = stud2;

    student stud3 = { 71.2, 3, 21 };
    simple_DB[2] = stud3;
    
    print_student(simple_DB[0]);
    print_student(simple_DB[1]);
    print_student(simple_DB[2]);

    // ügyesebben

    student* p_DB[STUD_CNT];

    for (int i = 0; i < STUD_CNT; i++) {
        p_DB[i] = student_init(i + STUD_CNT + 1);
    }

    for (int i = 0; i < STUD_CNT; i++) {
        print_student(*p_DB[i]);
    }
    student_free(p_DB);

    // 3. fázis
    advstud** heap_DB = (advstud**)malloc( STUD_CNT * sizeof(advstud*));
    if (heap_DB == NULL) { printf("Malloc Error!\n"); return 1; }

    for (int i = 0; i < STUD_CNT; i++) {
        heap_DB[i] = as_init(i + 2*STUD_CNT + 1, rand() % 3);
    }

    for (int i = 0; i < STUD_CNT; i++) {
        as_print(heap_DB[i]);
    }

    as_free(heap_DB);
    free(heap_DB);

    return 0;
}