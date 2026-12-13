#include "fastr.h"


extern size_t _kmp(char* text, char* pattern);

size_t fastr(char* text, char* pattern) {
    return _kmp(text, pattern);
}