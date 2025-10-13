# Создание случайных данных
set.seed(42) # Для воспроизводимости
x <- rnorm(100)
y <- rnorm(100)

# Генерация случайного имени файла
random_name <- paste0("scatter_plot_", sample(1000:9999, 1), ".png")

# Открытие PNG устройства
png(random_name, width = 800, height = 600)

# Построение диаграммы рассеяния
plot(x, y, main = "Scatter Plot", xlab = "X", ylab = "Y", pch = 19, col = "blue")

# Закрытие PNG устройства
dev.off()

cat("График сохранен в файл:", random_name, "\n")