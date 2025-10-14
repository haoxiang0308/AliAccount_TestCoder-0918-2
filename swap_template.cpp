#include <iostream>
#include <fstream>
#include <string>
#include <random>

// C++ 模板函数，用于交换两个变量的值
template<typename T>
void mySwap(T& a, T& b) {
    T temp = a;
    a = b;
    b = temp;
}

int main() {
    // 示例：交换两个整数
    int x = 10;
    int y = 20;
    std::cout << "交换前: x = " << x << ", y = " << y << std::endl;
    mySwap(x, y);
    std::cout << "交换后: x = " << x << ", y = " << y << std::endl;

    // 示例：交换两个字符串
    std::string str1 = "Hello";
    std::string str2 = "World";
    std::cout << "交换前: str1 = " << str1 << ", str2 = " << str2 << std::endl;
    mySwap(str1, str2);
    std::cout << "交换后: str1 = " << str1 << ", str2 = " << str2 << std::endl;

    // 生成随机文件名
    std::random_device rd;
    std::mt19937 gen(rd());
    std::uniform_int_distribution<> dis(10000, 99999);
    std::string filename = "swap_code_" + std::to_string(dis(gen)) + ".cpp";

    // 将模板函数代码写入随机命名的文件
    std::ofstream outFile(filename);
    if (outFile.is_open()) {
        outFile << "#include <iostream>\n";
        outFile << "#include <fstream>\n";
        outFile << "#include <string>\n";
        outFile << "#include <random>\n\n";
        outFile << "// C++ 模板函数，用于交换两个变量的值\n";
        outFile << "template<typename T>\n";
        outFile << "void mySwap(T& a, T& b) {\n";
        outFile << "    T temp = a;\n";
        outFile << "    a = b;\n";
        outFile << "    b = temp;\n";
        outFile << "}\n\n";
        outFile << "int main() {\n";
        outFile << "    // 示例：交换两个整数\n";
        outFile << "    int x = 10;\n";
        outFile << "    int y = 20;\n";
        outFile << "    std::cout << \"交换前: x = \" << x << \", y = \" << y << std::endl;\n";
        outFile << "    mySwap(x, y);\n";
        outFile << "    std::cout << \"交换后: x = \" << x << \", y = \" << y << std::endl;\n\n";
        outFile << "    // 示例：交换两个字符串\n";
        outFile << "    std::string str1 = \"Hello\";\n";
        outFile << "    std::string str2 = \"World\";\n";
        outFile << "    std::cout << \"交换前: str1 = \" << str1 << \", str2 = \" << str2 << std::endl;\n";
        outFile << "    mySwap(str1, str2);\n";
        outFile << "    std::cout << \"交换后: str1 = \" << str1 << \", str2 = \" << str2 << std::endl;\n\n";
        outFile << "    return 0;\n";
        outFile << "}\n";
        outFile.close();
        std::cout << "代码已保存到文件: " << filename << std::endl;
    } else {
        std::cerr << "无法创建文件!" << std::endl;
        return 1;
    }

    return 0;
}