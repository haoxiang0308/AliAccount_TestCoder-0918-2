# Генерация случайных данных
set.seed(42)  # Для воспроизводимости
n <- 100
x <- rnorm(n)
y <- rnorm(n) + x * 0.5  # Немного коррелируем с x

# Создание случайного имени файла для сохранения
random_num <- sample(1000:9999, 1)
filename <- paste0("scatter_plot_", random_num, ".png")

# Сохранение диаграммы рассеяния в файл PNG
png(filename)
plot(x, y, main=paste("Scatter Plot", random_num), xlab="X", ylab="Y")
dev.off()

cat("График сохранен в файл:", filename, "\n")