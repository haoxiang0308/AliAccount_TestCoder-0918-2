#!/usr/bin/env Rscript

# Загрузка необходимых библиотек (если потребуется)
# library(ggplot2) # Пример, если используется ggplot2

# Генерация случайных данных для диаграммы рассеяния
set.seed(42) # Для воспроизводимости
n <- 100
x <- rnorm(n)
y <- x + rnorm(n, sd = 0.5) # y немного коррелирует с x

# Функция для генерации случайного имени файла
random_name <- function(ext = "png") {
  paste0("plot_", format(Sys.time(), "%Y%m%d_%H%M%S"), "_", sample(1000:9999, 1), ".", ext)
}

# Выбор случайного имени файла
filename <- random_name("png")

# Открытие устройства для записи в файл
png(filename, width = 800, height = 600)

# Построение диаграммы рассеяния
plot(x, y, main = "Scatter Plot of Random Data", xlab = "X values", ylab = "Y values", pch = 19, col = "blue")

# Закрытие устройства (сохранение файла)
dev.off()

# Вывод имени созданного файла
cat("Plot saved to:", filename, "\n")