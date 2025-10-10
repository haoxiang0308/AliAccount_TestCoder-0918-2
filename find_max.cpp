#include <iostream>
#include <vector>
#include <algorithm>
#include <string>
#include <fstream>
#include <cstdlib>
#include <ctime>

int main() {
    // Example array, you can change this
    std::vector<int> array = {3, 7, 2, 9, 1};

    if (array.empty()) {
        std::cout << "Array is empty." << std::endl;
        return 1;
    }

    int max_element = *std::max_element(array.begin(), array.end());

    // Generate a random filename
    std::srand(std::time(0));
    int random_num = std::rand() % 10000; // Random number between 0 and 9999
    std::string filename = "max_result_" + std::to_string(random_num) + ".txt";

    // Write the result to the file
    std::ofstream file(filename);
    if (file.is_open()) {
        file << "Maximum element in the array: " << max_element << std::endl;
        file.close();
        std::cout << "Result written to " << filename << std::endl;
    } else {
        std::cout << "Could not open file for writing." << std::endl;
        return 1;
    }

    return 0;
}