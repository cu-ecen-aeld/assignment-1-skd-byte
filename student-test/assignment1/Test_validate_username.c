#include "unity.h"
#include <stdbool.h>
#include <stdlib.h>
#include "../../examples/autotest-validate/autotest-validate.h"
#include "../../assignment-autotest/test/assignment1/username-from-conf-file.h"


void test_username_match()
{
    const char *expected = my_username();
    char *actual = malloc_username_from_conf_file();

    TEST_ASSERT_EQUAL_STRING_MESSAGE(expected, actual, "Usernames do not match");

    free(actual); // important to avoid memory leak
}
