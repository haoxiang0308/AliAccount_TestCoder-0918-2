# R-скрипт для построения диаграммы рассеяния
# Загрузка данных
data(mtcars)

# Имя выходного файла изображения
output_file <- "scatter_plot_dce80efede.png"

# Открытие PNG-устройства
png(filename = output_file, width = 800, height = 600)

# Построение диаграммы рассеяния
plot(mtcars$wt, mtcars$mpg,
     main = "Диаграмма рассеяния: Вес vs. Пробег",
     xlab = "Вес (1000 lbs)",
     ylab = "Пробег (mpg)",
     pch = 19, # тип точки
     col = "blue" # цвет точки
)

# Закрытие PNG-устройства
dev.off()

cat("График сохранен в файл:", output_file, "\n")