#include <iostream>
#include <cassert>

void greet(); // Declaration

int main() {
    // Simple test to verify the function doesn't crash
    greet();
    
    // If we reach here, the test passed
    std::cout << "Test passed!" << std::endl;
    return 0;
}