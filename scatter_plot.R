# Генерация случайных данных для диаграммы рассеяния
set.seed(42)  # Для воспроизводимости
n <- 100
x <- rnorm(n)
y <- 2 * x + rnorm(n, sd = 0.5)

# Создание графика
plot(x, y, main = "Scatter Plot", xlab = "X", ylab = "Y")

# Генерация случайного имени файла
# Используем системный вызов для генерации уникального имени
random_filename <- paste0("scatter_plot_", as.numeric(Sys.time()), sample(1000:9999, 1), ".png")

# Сохранение графика в файл
png(random_filename)
plot(x, y, main = "Scatter Plot", xlab = "X", ylab = "Y")
dev.off()

cat("Plot saved to:", random_filename, "\n")