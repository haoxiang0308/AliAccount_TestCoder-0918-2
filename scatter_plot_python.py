import matplotlib.pyplot as plt
import numpy as np
import random
import string

# Генерация случайных данных
np.random.seed(123)  # для воспроизводимости
x = np.random.normal(size=100)
y = 2 * x + np.random.normal(size=100, scale=0.5)  # y линейно зависит от x с добавлением шума

# Создание диаграммы рассеяния
plt.figure(figsize=(8, 6))
plt.scatter(x, y, color='blue')
plt.title('Scatter Plot')
plt.xlabel('X')
plt.ylabel('Y')

# Добавление линии регрессии
coeffs = np.polyfit(x, y, 1)
poly_line = np.poly1d(coeffs)
plt.plot(x, poly_line(x), color='red')

# Генерация случайного имени файла
random_name = 'scatter_plot_' + ''.join(random.choices(string.ascii_letters + string.digits, k=8)) + '.png'

# Сохранение диаграммы в файл
plt.savefig(random_name)
plt.close()

print(f"Scatter plot saved as: {random_name}")