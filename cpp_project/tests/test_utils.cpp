#include <gtest/gtest.h>
#include "utils.h"

TEST(UtilsTest, PrintMessageTest) {
    // This is a simple test that just verifies compilation
    // In a real scenario, you might use a testing framework that can capture stdout
    utils::print_message("Test message");
    SUCCEED();
}