#include <string.h>
#include <CUnit/Basic.h>
#include <stdio.h>

#include "fastr.h"
#include "test_fastr.h"


void test_1(void) {
    // Arrange
    char* text = "looooooongmegastring";
    char* pattern = "ong";
    char* pos = strstr(text, pattern);

    // Act
    size_t index = fastr(text, pattern);

    // Assert
    CU_ASSERT_EQUAL(text[index], pos[0]);
}