#include <iostream>
#include <vector>
#include <algorithm>
#include <fstream>
#include <string>
#include <random>

int main() {
    // Пример массива
    std::vector<int> array = {3, 7, 2, 9, 1};

    // Найти максимальное число
    int max_value = *std::max_element(array.begin(), array.end());

    // Генерация случайного имени файла
    std::random_device rd;
    std::mt19937 gen(rd());
    std::uniform_int_distribution<> dis(10000, 99999);
    std::string filename = "output_" + std::to_string(dis(gen)) + ".txt";

    // Запись результата в файл
    std::ofstream file(filename);
    if (file.is_open()) {
        file << "Максимальное число в массиве: " << max_value << std::endl;
        file.close();
        std::cout << "Результат записан в файл: " << filename << std::endl;
    } else {
        std::cerr << "Не удалось создать файл!" << std::endl;
        return 1;
    }

    return 0;
}