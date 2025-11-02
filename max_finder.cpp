#include <iostream>
#include <fstream>
#include <vector>
#include <algorithm>
#include <random>
#include <string>
#include <ctime>

std::string generateRandomFilename() {
    const std::string charset = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789";
    std::random_device rd;
    std::mt19937 gen(rd());
    std::uniform_int_distribution<> dis(0, charset.size() - 1);
    
    std::string filename = "/workspace/";
    int length = 8 + (rd() % 8); // Random length between 8 and 15 characters
    
    for (int i = 0; i < length; ++i) {
        filename += charset[dis(gen)];
    }
    
    filename += ".txt"; // Add file extension
    return filename;
}

int main() {
    // Example array - you can modify this as needed
    std::vector<int> arr = {3, 7, 2, 9, 1, 8, 5, 6, 4};
    
    // Find the maximum element
    int max_element = *std::max_element(arr.begin(), arr.end());
    
    // Generate a random filename
    std::string filename = generateRandomFilename();
    
    // Write the maximum element to the file
    std::ofstream file(filename);
    if (file.is_open()) {
        file << "Maximum number in the array: " << max_element << std::endl;
        
        // Optionally, also write the original array
        file << "Array elements: ";
        for (size_t i = 0; i < arr.size(); ++i) {
            file << arr[i];
            if (i < arr.size() - 1) file << ", ";
        }
        file << std::endl;
        
        file.close();
        std::cout << "Maximum number " << max_element << " found and saved to " << filename << std::endl;
    } else {
        std::cerr << "Unable to open file " << filename << std::endl;
        return 1;
    }
    
    return 0;
}