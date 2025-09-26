#include <iostream>
#include <vector>
#include <algorithm>
#include <fstream>
#include <string>
#include <random>

int main() {
    // Example array
    std::vector<int> numbers = {3, 7, 2, 9, 1};

    // Find the maximum element
    auto max_it = std::max_element(numbers.begin(), numbers.end());
    int max_num = *max_it;

    // Generate a random filename
    std::random_device rd;
    std::mt19937 gen(rd());
    std::uniform_int_distribution<> dis(10000, 99999);
    std::string filename = "max_result_" + std::to_string(dis(gen)) + ".txt";

    // Write the result to the file
    std::ofstream file(filename);
    if (file.is_open()) {
        file << "Maximum number in the array: " << max_num << std::endl;
        file.close();
        std::cout << "Maximum number found: " << max_num << std::endl;
        std::cout << "Result saved to: " << filename << std::endl;
    } else {
        std::cerr << "Could not open file for writing." << std::endl;
        return 1;
    }

    return 0;
}