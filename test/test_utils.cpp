#include <iostream>
#include "../src/utils.h"

int main() {
    int result = add(2, 3);
    if (result == 5) {
        std::cout << "Test passed: add(2, 3) = " << result << std::endl;
        return 0;
    } else {
        std::cout << "Test failed: add(2, 3) = " << result << std::endl;
        return 1;
    }
}