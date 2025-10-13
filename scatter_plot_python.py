import matplotlib.pyplot as plt
import numpy as np
import random
import time

# Генерация случайных данных
np.random.seed(42) # Для воспроизводимости
x = np.random.randn(100)
y = 2 * x + np.random.randn(100, ) * 0.5

# Создание имени файла с использованием случайного числа и временной метки
# Формат: plot_YYYYMMDD_hhmmss_XXXXX.png, где XXXXX - случайное число
plot_filename = f"plot_{time.strftime('%Y%m%d_%H%M%S')}_{random.randint(10000, 99999)}.png"

# Построение диаграммы рассеяния
plt.figure(figsize=(8, 6))
plt.scatter(x, y)
plt.title("Диаграмма рассеяния (Python)")
plt.xlabel("X")
plt.ylabel("Y")

# Сохранение в файл
plt.savefig(plot_filename)
plt.close() # Закрываем фигуру, чтобы освободить память

print(f"Диаграмма рассеяния (Python) сохранена в файл: {plot_filename}")