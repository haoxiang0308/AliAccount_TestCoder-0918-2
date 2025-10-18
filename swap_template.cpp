#include <iostream>
#include <fstream>
#include <string>
#include <random>
#include <chrono>

// 模板函数：交换两个变量的值
template<typename T>
void swapValues(T& a, T& b) {
    T temp = a;
    a = b;
    b = temp;
}

// 生成随机文件名
std::string generateRandomFileName(const std::string& extension = ".txt") {
    // 使用当前时间作为种子
    auto seed = std::chrono::high_resolution_clock::now().time_since_epoch().count();
    std::mt19937 generator(seed);
    
    // 生成随机数作为文件名的一部分
    std::uniform_int_distribution<int> distribution(100000, 999999);
    int randomNum = distribution(generator);
    
    return "swap_output_" + std::to_string(randomNum) + extension;
}

// 将交换后的值保存到随机命名的文件中
template<typename T>
void saveToRandomFile(const T& a, const T& b, const std::string& description = "") {
    std::string filename = generateRandomFileName(".txt");
    
    std::ofstream file(filename);
    if (file.is_open()) {
        if (!description.empty()) {
            file << description << std::endl;
        }
        file << "Value A: " << a << std::endl;
        file << "Value B: " << b << std::endl;
        file.close();
        std::cout << "Values saved to file: " << filename << std::endl;
    } else {
        std::cerr << "Unable to open file: " << filename << std::endl;
    }
}

int main() {
    // 示例：交换整数
    int x = 10, y = 20;
    std::cout << "Before swap - x: " << x << ", y: " << y << std::endl;
    swapValues(x, y);
    std::cout << "After swap - x: " << x << ", y: " << y << std::endl;
    saveToRandomFile(x, y, "Integer swap result:");
    
    // 示例：交换浮点数
    double a = 3.14, b = 2.71;
    std::cout << "\nBefore swap - a: " << a << ", b: " << b << std::endl;
    swapValues(a, b);
    std::cout << "After swap - a: " << a << ", b: " << b << std::endl;
    saveToRandomFile(a, b, "Double swap result:");
    
    // 示例：交换字符串
    std::string str1 = "Hello", str2 = "World";
    std::cout << "\nBefore swap - str1: " << str1 << ", str2: " << str2 << std::endl;
    swapValues(str1, str2);
    std::cout << "After swap - str1: " << str1 << ", str2: " << str2 << std::endl;
    saveToRandomFile(str1, str2, "String swap result:");
    
    return 0;
}