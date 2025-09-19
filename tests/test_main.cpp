#include <cassert>
#include <iostream>
#include "utils.h"

int main() {
    // Simple test
    std::cout << "Running tests..." << std::endl;
    utils::print_message("Test message");
    std::cout << "Tests completed successfully!" << std::endl;
    return 0;
}