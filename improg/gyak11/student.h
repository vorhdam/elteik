#ifndef STUDENT_H
#define STUDENT_H

struct Student_A {
    int id; // 4 byte
    double avg; // 8 byte
    short int age; // 2 byte
}; // Ez túl nagy

struct Student_B {
    double avg; // 8 byte
    int id; // 4 byte
    short int age; // 2 byte
}; // Ez pont jó

struct Student_C {
    double avg; // 8 byte
    short int age; // 2 byte
    int id; // 4 byte
}; // Itt a padding rossz helyen van

typedef struct Student_B student;

void s_array_init(int s_id[], double s_avg[], short int s_age[]);
void print_student(student s);
student* student_init(int id);
void student_free(student* s_arr[]);

#endif