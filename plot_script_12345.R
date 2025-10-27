# R script to create a bar chart

# Sample data
categories <- c("Product A", "Product B", "Product C", "Product D")
sales <- c(150, 200, 175, 225)

# Create bar chart
barplot(sales, 
        names.arg = categories,
        main = "Sales by Product",
        xlab = "Products",
        ylab = "Sales (in thousands)",
        col = "lightgreen",
        border = "darkgreen")

# Optional: Save the plot to a file
# png("sales_chart.png", width = 800, height = 600)
# barplot(sales,
#         names.arg = categories,
#         main = "Sales by Product",
#         xlab = "Products",
#         ylab = "Sales (in thousands)",
#         col = "lightgreen",
#         border = "darkgreen")
# dev.off()