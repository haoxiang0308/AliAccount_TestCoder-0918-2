#include <iostream>
#include <fstream>
#include <string>
#include <random>

// 模板函数：交换两个变量的值
template<typename T>
void swap_values(T& a, T& b) {
    T temp = a;
    a = b;
    b = temp;
}

// 生成随机文件名
std::string generate_random_filename(const std::string& extension = ".txt") {
    std::random_device rd;
    std::mt19937 gen(rd());
    std::uniform_int_distribution<> dis(10000, 99999);
    return "temp_swap_" + std::to_string(dis(gen)) + extension;
}

// 将交换后的值保存到文件
template<typename T>
void save_to_file(const T& val1, const T& val2, const std::string& filename) {
    std::ofstream file(filename);
    if (file.is_open()) {
        file << val1 << "\n" << val2 << "\n";
        file.close();
        std::cout << "Values saved to " << filename << std::endl;
    } else {
        std::cerr << "Error: Could not open file " << filename << " for writing." << std::endl;
    }
}

int main() {
    // 示例：交换两个整数
    int x = 5;
    int y = 10;
    std::cout << "Before swap: x = " << x << ", y = " << y << std::endl;
    swap_values(x, y);
    std::cout << "After swap: x = " << x << ", y = " << y << std::endl;

    // 生成随机文件名并保存
    std::string filename = generate_random_filename(".txt");
    save_to_file(x, y, filename);

    // 示例：交换两个字符串
    std::string s1 = "Hello";
    std::string s2 = "World";
    std::cout << "\nBefore swap: s1 = " << s1 << ", s2 = " << s2 << std::endl;
    swap_values(s1, s2);
    std::cout << "After swap: s1 = " << s1 << ", s2 = " << s2 << std::endl;

    // 生成另一个随机文件名并保存
    std::string filename2 = generate_random_filename(".txt");
    save_to_file(s1, s2, filename2);

    return 0;
}