# 加载ggplot2包用于绘图
library(ggplot2)

# 创建示例数据框
data <- data.frame(
  category = c("A", "B", "C", "D"),
  value = c(10, 15, 8, 12)
)

# 使用ggplot2创建柱状图
p <- ggplot(data, aes(x = category, y = value)) +
  geom_col(fill = "skyblue", alpha = 0.7) +
  labs(title = "示例柱状图", x = "类别", y = "数值") +
  theme_minimal()

# 显示图形
print(p)

# 将绘图代码保存到一个随机命名的R文件中
# 生成一个包含时间戳的随机名称，以确保唯一性
random_name <- paste0("plot_script_", format(Sys.time(), "%Y%m%d_%H%M%S"), ".R")

# 将当前环境中的代码（或你想要保存的特定代码段）写入文件
# 这里我们创建一个包含绘图代码的字符串向量，然后写入
plot_code <- c(
  "# Generated R script for bar plot",
  "library(ggplot2)",
  "data <- data.frame(",
  "  category = c(\"A\", \"B\", \"C\", \"D\"),",
  "  value = c(10, 15, 8, 12)",
  ")",
  "p <- ggplot(data, aes(x = category, y = value)) +",
  "  geom_col(fill = \"skyblue\", alpha = 0.7) +",
  "  labs(title = \"示例柱状图\", x = \"类别\", y = \"数值\") +",
  "  theme_minimal()",
  "print(p)"
)

writeLines(plot_code, random_name)

cat("绘图脚本已保存到:", random_name, "\n")