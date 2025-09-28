#include <iostream>
#include <fstream>
#include <string>
#include <random>

// 模板函数：交换两个变量的值
template<typename T>
void mySwap(T& a, T& b) {
    T temp = a;
    a = b;
    b = temp;
}

// 生成随机文件名的辅助函数
std::string generateRandomFileName(const std::string& extension = ".txt") {
    std::random_device rd;
    std::mt19937 gen(rd());
    std::uniform_int_distribution<> dis(10000, 99999);
    return "random_file_" + std::to_string(dis(gen)) + extension;
}

int main() {
    // 测试交换整数
    int x = 10;
    int y = 20;
    std::cout << "交换前: x = " << x << ", y = " << y << std::endl;
    mySwap(x, y);
    std::cout << "交换后: x = " << x << ", y = " << y << std::endl;

    // 测试交换字符串
    std::string str1 = "Hello";
    std::string str2 = "World";
    std::cout << "交换前: str1 = " << str1 << ", str2 = " << str2 << std::endl;
    mySwap(str1, str2);
    std::cout << "交换后: str1 = " << str1 << ", str2 = " << str2 << std::endl;

    // 将结果保存到随机命名的文件中
    std::string filename = generateRandomFileName(".cpp_result");
    std::ofstream outFile(filename);
    if (outFile.is_open()) {
        outFile << "交换后的值:\n";
        outFile << "x = " << x << "\n";
        outFile << "y = " << y << "\n";
        outFile << "str1 = " << str1 << "\n";
        outFile << "str2 = " << str2 << "\n";
        outFile.close();
        std::cout << "结果已保存到文件: " << filename << std::endl;
    } else {
        std::cerr << "无法创建文件!" << std::endl;
    }

    return 0;
}