#include <string.h>
#include <CUnit/Basic.h>
#include <stdio.h>
#include <time.h>
#include <stdlib.h>

#include "fastr.h"
#include "test_fastr.h"


void test_1(void) {
    // Arrange
    char* text = "looooooongmegastring";
    char* pattern = "ong";
    char* ptr = strstr(text, pattern);

    // Act
    size_t index = fastr(text, pattern);

    // Assert
    CU_ASSERT_EQUAL(text[index], ptr[0]);
}

void test_2(void) {
    // Arrange
    char* text = "looasdfjskdfjksdjfasdldld";
    char* pattern = "asd";
    char* ptr = strstr(text, pattern);

    // Act
    size_t index = fastr(text, pattern);

    // Assert
    CU_ASSERT_EQUAL(text[index], ptr[0]);
}

void test_3(void) {
    // Arrange
    size_t n = 100000000;
    char* text = malloc(n+1);
    char pattern[100+1] = {0};

    for (size_t i = 0; i < n; i++) {
        if (i >= 1000100 && i < 1000200) {
            text[i] = 'a';
        }
        else
            text[i] = '!' + (i % ('~' - '!' + 1));
    }
    for (size_t i = 0; i < 100; i++)
        pattern[i] = 'a';

    pattern[100] = '\0';
    text[n] = '\0';


    // Act
    struct timespec t0, t1;
    clock_gettime(CLOCK_MONOTONIC, &t0);

    size_t index = fastr(text, pattern);
    index = fastr(text, pattern);
    index = fastr(text, pattern);

    clock_gettime(CLOCK_MONOTONIC, &t1);
    double ns = (t1.tv_sec - t0.tv_sec) * 1e9 + (t1.tv_nsec - t0.tv_nsec);
    printf("\n\nstrstr: %.6f\n", ns / 1000000 / 3);



    clock_gettime(CLOCK_MONOTONIC, &t0);

    char* ptr = strstr(text, pattern);
    ptr = strstr(text, pattern);
    ptr = strstr(text, pattern);

    clock_gettime(CLOCK_MONOTONIC, &t1);
    ns = (t1.tv_sec - t0.tv_sec) * 1e9 + (t1.tv_nsec - t0.tv_nsec);
    printf("fastr: %.6f\n\n", ns / 1000000 / 3);


    // Assert
    CU_ASSERT_EQUAL(text[index], ptr[0]);

    // Clean up
    free(text);
}