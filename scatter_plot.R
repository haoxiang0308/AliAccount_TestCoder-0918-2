# Создание диаграммы рассеяния с использованием базовых функций R

# Генерация случайных данных
set.seed(123)  # для воспроизводимости
x <- rnorm(100)
y <- 2 * x + rnorm(100, sd = 0.5)  # y линейно зависит от x с добавлением шума

# Создание данных в виде data frame
data <- data.frame(x = x, y = y)

# Имя выходного файла (PNG) со случайным именем
output_file <- paste0("scatter_plot_", sample(10000:99999, 1), ".png")

# Построение диаграммы рассеяния
png(output_file, width = 800, height = 600)
plot(data$x, data$y, 
     main = "Scatter Plot", 
     xlab = "X", 
     ylab = "Y",
     pch = 19,  # тип точки (закрашенный круг)
     col = "blue"  # цвет точек
)
abline(lm(y ~ x, data = data), col = "red")  # добавление линии регрессии
dev.off()  # закрытие устройства вывода

cat("Scatter plot saved as:", output_file, "\n")