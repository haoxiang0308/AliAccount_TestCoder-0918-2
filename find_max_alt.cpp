#include <iostream>
#include <vector>
#include <algorithm>
#include <string>
#include <random>
#include <fstream>

int main() {
    // Пример массива целых чисел
    std::vector<int> numbers = {3, 7, 2, 9, 1};

    // Проверка на пустой массив
    if (numbers.empty()) {
        std::cout << "Массив пуст." << std::endl;
        return 1;
    }

    // Нахождение максимального элемента
    int max_num = *std::max_element(numbers.begin(), numbers.end());

    // Генерация случайного имени файла
    std::random_device rd;
    std::mt19937 gen(rd());
    std::uniform_int_distribution<> dis(10000, 99999);
    std::string filename = "max_result_" + std::to_string(dis(gen)) + ".txt";

    // Запись результата в файл
    std::ofstream file(filename);
    if (file.is_open()) {
        file << "Максимальное число в массиве: " << max_num << std::endl;
        file.close();
        std::cout << "Результат записан в файл: " << filename << std::endl;
    } else {
        std::cerr << "Не удалось создать файл: " << filename << std::endl;
        return 1;
    }

    return 0;
}