# Генерация случайных данных
set.seed(42)  # Для воспроизводимости результатов
x <- rnorm(100)
y <- rnorm(100)

# Создание диаграммы рассеяния
plot(x, y, main="Диаграмма рассеяния", xlab="X", ylab="Y")

# Генерация случайного имени файла
random_name <- paste0(sample(c(letters, 0:9), 10, replace=TRUE), collapse="")
filename <- paste0("/workspace/", random_name, ".png")

# Сохранение диаграммы в файл PNG
png(filename)
plot(x, y, main="Диаграмма рассеяния", xlab="X", ylab="Y")
dev.off()

cat("Диаграмма рассеяния сохранена в файл:", filename, "\n")