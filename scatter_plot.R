# Генерация случайных данных
set.seed(123) # Для воспроизводимости
x <- rnorm(100)
y <- 2 * x + rnorm(100, sd = 0.5)

# Создание диаграммы рассеяния
plot(x, y, main = "Диаграмма рассеяния", xlab = "X", ylab = "Y")

# Сохранение графика в файл PNG
png("scatter_plot_output.png")
plot(x, y, main = "Диаграмма рассеяния", xlab = "X", ylab = "Y")
dev.off()