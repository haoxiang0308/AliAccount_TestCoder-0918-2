# 生成示例数据
categories <- c("A", "B", "C", "D", "E")
values <- c(23, 45, 56, 78, 32)
data <- data.frame(categories, values)

# 创建柱状图
barplot(height = data$values,
        names.arg = data$categories,
        xlab = "Categories",
        ylab = "Values",
        main = "Sample Bar Chart",
        col = "steelblue",
        border = "black")

# 保存图表到文件
dev.copy(png, filename = "bar_chart.png", width = 600, height = 400)
dev.off()

print("柱状图已保存到 bar_chart.png")