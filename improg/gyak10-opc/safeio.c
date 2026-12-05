#include <stdio.h>
#include <string.h>
#include <stdlib.h>
#include "shared.h"

void clear_stream( void ) {
    int c;
    while (c = getchar() != '\n' && c != EOF);
}

char * read_string( char str[] ) {
    char* c = fgets(str, BUFFER, stdin);
    if (c == NULL) return c;
    if (strchr(str, '\n') != NULL) {
        *strchr(str, '\n') = '\0';
    } else {
        clear_stream();
    }

    return c;
}

char * stringin( void ) {
    char tempStr[BUFFER];
    read_string(tempStr);
    int n = strlen(tempStr) + 1; // \0 is kell memória (+ 1)

    char* finalStr = (char*)malloc( n * sizeof(char) );
    if ( finalStr == NULL ) { printf("MALLOC ERROR\n"); return NULL; }

    // calloc(elem_szam, byte_igeny)
    memset(finalStr, '\0', n);
    strcpy(finalStr, tempStr);

    return finalStr;
}