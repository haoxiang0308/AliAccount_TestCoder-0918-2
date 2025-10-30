#include <iostream>
#include <fstream>
#include <string>
#include <random>
#include <sstream>

// 模板函数：交换两个变量的值
template<typename T>
void swapValues(T& a, T& b) {
    T temp = a;
    a = b;
    b = temp;
}

// 生成随机文件名
std::string generateRandomFilename(const std::string& extension = ".txt") {
    std::random_device rd;
    std::mt19937 gen(rd());
    std::uniform_int_distribution<> dis(0, 15);
    
    std::stringstream ss;
    ss << "random_";
    
    // 生成16位随机十六进制字符串作为文件名
    for(int i = 0; i < 16; ++i) {
        ss << std::hex << dis(gen);
    }
    ss << extension;
    
    return ss.str();
}

// 将交换后的值保存到随机命名的文件中
template<typename T>
void saveSwappedValuesToFile(T& a, T& b, const std::string& varNameA = "a", const std::string& varNameB = "b") {
    // 先交换值
    swapValues(a, b);
    
    // 生成随机文件名
    std::string filename = generateRandomFilename(".txt");
    
    // 保存到文件
    std::ofstream file(filename);
    if(file.is_open()) {
        file << varNameA << " = " << a << std::endl;
        file << varNameB << " = " << b << std::endl;
        file.close();
        std::cout << "Swapped values saved to file: " << filename << std::endl;
    } else {
        std::cerr << "Error: Could not open file " << filename << " for writing." << std::endl;
    }
}

// 示例用法
int main() {
    int x = 10;
    int y = 20;
    
    std::cout << "Before swap: x = " << x << ", y = " << y << std::endl;
    
    // 交换并保存到文件
    saveSwappedValuesToFile(x, y, "x", "y");
    
    std::cout << "After swap: x = " << x << ", y = " << y << std::endl;
    
    // 测试其他类型
    double a = 3.14;
    double b = 2.71;
    
    std::cout << "\nBefore swap: a = " << a << ", b = " << b << std::endl;
    
    saveSwappedValuesToFile(a, b, "a", "b");
    
    std::cout << "After swap: a = " << a << ", b = " << b << std::endl;
    
    // 测试字符串类型
    std::string str1 = "Hello";
    std::string str2 = "World";
    
    std::cout << "\nBefore swap: str1 = " << str1 << ", str2 = " << str2 << std::endl;
    
    saveSwappedValuesToFile(str1, str2, "str1", "str2");
    
    std::cout << "After swap: str1 = " << str1 << ", str2 = " << str2 << std::endl;
    
    return 0;
}