#include <iostream>
#include <vector>
#include <algorithm>
#include <random>
#include <ctime>

int main() {
    // Используем текущее время для инициализации генератора случайных чисел
    std::srand(std::time(0));

    // Создаем массив из 10 случайных чисел от 1 до 100
    const int size = 10;
    std::vector<int> arr(size);
    for (int& num : arr) {
        num = std::rand() % 100 + 1;
    }

    // Выводим массив
    std::cout << "Массив: ";
    for (int num : arr) {
        std::cout << num << " ";
    }
    std::cout << std::endl;

    // Находим максимальный элемент
    int max_val = *std::max_element(arr.begin(), arr.end());

    std::cout << "Максимальное значение: " << max_val << std::endl;

    return 0;
}