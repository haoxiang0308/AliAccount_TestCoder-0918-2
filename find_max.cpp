#include <iostream>
#include <vector>
#include <algorithm>
#include <string>
#include <cstdlib>
#include <ctime>

int main() {
    // Initialize random seed
    std::srand(std::time(0));

    // Create a sample array
    std::vector<int> arr = {3, 7, 2, 9, 1};

    // Find the maximum element
    int max_val = *std::max_element(arr.begin(), arr.end());

    // Generate a random filename
    std::string filename = "max_result_" + std::to_string(std::rand()) + ".txt";

    // Open the file for writing
    FILE* file = fopen(filename.c_str(), "w");
    if (file != nullptr) {
        // Write the result to the file
        fprintf(file, "Maximum value in the array: %d\n", max_val);
        fclose(file);
        std::cout << "Result written to " << filename << std::endl;
    } else {
        std::cerr << "Error: Could not open file for writing." << std::endl;
        return 1;
    }

    return 0;
}