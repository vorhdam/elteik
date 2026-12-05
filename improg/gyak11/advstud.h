#ifndef ADVSTUD_H
#define ADVSTUD_H

enum SType{ BSc, MSc, PhD };

typedef struct AdvStudent {
    union Data {
        struct Publication {
            double imp;
            unsigned int erdos; 
        } pub; // 16 bájt
        double ci; // 8 bájt
        int courses; // 4 bájt
    } data;

    double avg; // 8 bájt
    int id; // 4 bájt
    enum SType degree; // 4 bájt
    short int age; // 2 bájt
} advstud;

void as_print(advstud* s);
advstud* as_init(int id, enum SType _degree);
void as_free(advstud* s_arr[]);

#endif