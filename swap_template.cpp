#include <iostream>
#include <fstream>
#include <string>
#include <random>
#include <chrono>

// 模板函数：交换两个变量的值
template<typename T>
void swap(T& a, T& b) {
    T temp = a;
    a = b;
    b = temp;
}

// 生成随机文件名
std::string generateRandomFileName(const std::string& extension = ".txt") {
    // 使用当前时间作为随机种子
    auto seed = std::chrono::high_resolution_clock::now().time_since_epoch().count();
    std::mt19937 generator(seed);
    
    // 生成随机数作为文件名的一部分
    std::uniform_int_distribution<int> distribution(100000, 999999);
    int randomNum = distribution(generator);
    
    return "swap_result_" + std::to_string(randomNum) + extension;
}

// 将交换后的值保存到文件
template<typename T>
std::string saveSwapResult(T& a, T& b, const std::string& description = "") {
    // 交换值
    swap(a, b);
    
    // 生成随机文件名
    std::string fileName = generateRandomFileName(".txt");
    
    // 打开文件并写入结果
    std::ofstream file(fileName);
    if (file.is_open()) {
        file << "Swap Result\n";
        file << "============\n";
        if (!description.empty()) {
            file << "Description: " << description << "\n";
        }
        file << "Value A after swap: " << a << "\n";
        file << "Value B after swap: " << b << "\n";
        file.close();
        std::cout << "Swap result saved to file: " << fileName << std::endl;
        return fileName;
    } else {
        std::cerr << "Error: Could not open file " << fileName << " for writing." << std::endl;
        return "";
    }
}

// 示例用法
int main() {
    // 测试整数交换
    int x = 10, y = 20;
    std::cout << "Before swap: x = " << x << ", y = " << y << std::endl;
    std::string file1 = saveSwapResult(x, y, "Integer swap example");
    std::cout << "After swap: x = " << x << ", y = " << y << std::endl << std::endl;
    
    // 测试浮点数交换
    double a = 3.14, b = 2.71;
    std::cout << "Before swap: a = " << a << ", b = " << b << std::endl;
    std::string file2 = saveSwapResult(a, b, "Double swap example");
    std::cout << "After swap: a = " << a << ", b = " << b << std::endl << std::endl;
    
    // 测试字符串交换
    std::string str1 = "Hello", str2 = "World";
    std::cout << "Before swap: str1 = " << str1 << ", str2 = " << str2 << std::endl;
    std::string file3 = saveSwapResult(str1, str2, "String swap example");
    std::cout << "After swap: str1 = " << str1 << ", str2 = " << str2 << std::endl;
    
    return 0;
}