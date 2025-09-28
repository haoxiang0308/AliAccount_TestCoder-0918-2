# Задаем seed для воспроизводимости
set.seed(42)

# Создаем случайные данные
n <- 100
x <- rnorm(n)
y <- 2 * x + rnorm(n, sd = 0.5)

# Генерируем случайное имя файла
random_name <- paste0("scatter_plot_", sample(10000:99999, 1), ".png")

# Сохраняем диаграмму рассеяния в файл
png(random_name, width = 800, height = 600)
plot(x, y, main = "Scatter Plot", xlab = "X", ylab = "Y", pch = 19, col = "blue")
abline(lm(y ~ x), col = "red")  # Добавляем линию регрессии
dev.off()

cat("Диаграмма рассеяния сохранена в файл:", random_name, "\n")