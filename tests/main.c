#include <CUnit/Basic.h>

#include "test_fastr.h"


CU_ErrorCode cleanup() {
    CU_cleanup_registry();
    return CU_get_error();
}

int main() {
    CU_pSuite suite = NULL;
    if (CUE_SUCCESS != CU_initialize_registry()) return CU_get_error();

    suite = CU_add_suite("Suite #1", NULL, NULL);
    if (suite == NULL) cleanup();

    if (!CU_add_test(suite, "Test #1", test_1)) cleanup();
    if (!CU_add_test(suite, "Test #2", test_2)) cleanup();
    if (!CU_add_test(suite, "Test #3", test_3)) cleanup();

    CU_basic_set_mode(CU_BRM_VERBOSE);
    CU_basic_run_tests();
    cleanup();
}