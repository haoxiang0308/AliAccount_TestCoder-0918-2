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
    std::uniform_int_distribution<int> distribution(100000, 999999); // 生成6位随机数
    
    int randomNum = distribution(generator);
    return "swap_output_" + std::to_string(randomNum) + extension;
}

// 将交换操作保存到随机命名的文件中
template<typename T>
void swapAndSave(T& a, T& b, const std::string& variableNameA = "a", const std::string& variableNameB = "b") {
    std::cout << "交换前: " << variableNameA << " = " << a << ", " << variableNameB << " = " << b << std::endl;
    
    // 执行交换
    swap(a, b);
    
    std::cout << "交换后: " << variableNameA << " = " << a << ", " << variableNameB << " = " << b << std::endl;
    
    // 生成随机文件名
    std::string fileName = generateRandomFileName(".txt");
    
    // 将交换结果保存到文件
    std::ofstream file(fileName);
    if (file.is_open()) {
        file << "变量交换结果:\n";
        file << variableNameA << " = " << a << "\n";
        file << variableNameB << " = " << b << "\n";
        file.close();
        std::cout << "结果已保存到文件: " << fileName << std::endl;
    } else {
        std::cerr << "无法创建文件: " << fileName << std::endl;
    }
}

// 示例用法
int main() {
    // 测试整数交换
    int x = 10, y = 20;
    std::cout << "=== 整数交换测试 ===" << std::endl;
    swapAndSave(x, y, "x", "y");
    
    std::cout << std::endl;
    
    // 测试浮点数交换
    double a = 3.14, b = 2.71;
    std::cout << "=== 浮点数交换测试 ===" << std::endl;
    swapAndSave(a, b, "a", "b");
    
    std::cout << std::endl;
    
    // 测试字符串交换
    std::string str1 = "Hello", str2 = "World";
    std::cout << "=== 字符串交换测试 ===" << std::endl;
    swapAndSave(str1, str2, "str1", "str2");
    
    return 0;
}