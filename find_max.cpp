#include <iostream>
#include <fstream>
#include <vector>
#include <algorithm>
#include <random>
#include <string>

int main() {
    // Определение массива чисел
    std::vector<int> numbers = {3, 7, 2, 9, 1, 8, 4};

    // Поиск максимального числа в массиве
    int max_num = *std::max_element(numbers.begin(), numbers.end());

    // Генерация случайного имени файла
    std::random_device rd;
    std::mt19937 gen(rd());
    std::uniform_int_distribution<> dis(1000, 9999); // Генерация случайного числа для имени файла
    std::string filename = "max_result_" + std::to_string(dis(gen)) + ".txt";

    // Сохранение максимального числа в файл
    std::ofstream file(filename);
    if (file.is_open()) {
        file << max_num << std::endl;
        file.close();
        std::cout << "Максимальное число " << max_num << " сохранено в файл " << filename << std::endl;
    } else {
        std::cerr << "Не удалось открыть файл для записи!" << std::endl;
        return 1;
    }

    return 0;
}