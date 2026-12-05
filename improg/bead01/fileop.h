#include "rle.h"
#ifndef FILEOP_H
#define FILEOP_H

char* beolvas(const char* fileName);
void mentes(const char* fileName, const TomoritettAdat* t);
TomoritettAdat* betoltes(const char* fileName);
long meret(const char* fileName);

#endif