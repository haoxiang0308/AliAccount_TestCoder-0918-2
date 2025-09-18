# Скрипт R для построения диаграммы рассеяния
# Генерация случайных данных
set.seed(123) # для воспроизводимости
x <- rnorm(100, mean = 50, sd = 10)
y <- 2 * x + rnorm(100, mean = 0, sd = 5)

# Создание диаграммы рассеяния
plot(x, y, 
     main = "Диаграмма рассеяния случайных данных",
     xlab = "Переменная X",
     ylab = "Переменная Y",
     pch = 19,
     col = "blue")

# Добавление линии регрессии
abline(lm(y ~ x), col = "red", lwd = 2)

# Сохранение графика в файл
png("/workspace/r_plots/scatter_plot.png", width = 800, height = 600)
plot(x, y, 
     main = "Диаграмма рассеяния случайных данных",
     xlab = "Переменная X",
     ylab = "Переменная Y",
     pch = 19,
     col = "blue")
abline(lm(y ~ x), col = "red", lwd = 2)
dev.off()

cat("График сохранен в /workspace/r_plots/scatter_plot.png\n")