#include <iostream>
#include <fstream>
#include <string>
#include <random>

// 模板函数，用于交换两个变量的值
template<typename T>
void swap(T& a, T& b) {
    T temp = a;
    a = b;
    b = temp;
}

int main() {
    // 生成随机文件名
    std::random_device rd;
    std::mt19937 gen(rd());
    std::uniform_int_distribution<> dis(10000, 99999);
    std::string filename = "swap_result_" + std::to_string(dis(gen)) + ".txt";
    
    // 创建文件流对象
    std::ofstream outFile(filename);

    // 测试整数交换
    int x = 5, y = 10;
    std::cout << "交换前: x = " << x << ", y = " << y << std::endl;
    swap(x, y);
    std::cout << "交换后: x = " << x << ", y = " << y << std::endl;

    // 将结果写入文件
    outFile << "整数交换结果:\n";
    outFile << "x = " << x << "\n";
    outFile << "y = " << y << "\n";

    // 测试字符串交换
    std::string s1 = "Hello", s2 = "World";
    std::cout << "交换前: s1 = " << s1 << ", s2 = " << s2 << std::endl;
    swap(s1, s2);
    std::cout << "交换后: s1 = " << s1 << ", s2 = " << s2 << std::endl;

    // 将结果写入文件
    outFile << "\n字符串交换结果:\n";
    outFile << "s1 = " << s1 << "\n";
    outFile << "s2 = " << s2 << "\n";

    outFile.close();
    std::cout << "结果已保存到文件: " << filename << std::endl;

    return 0;
}