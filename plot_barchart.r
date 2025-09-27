# R script to create a bar chart
# Define data
categories <- c("A", "B", "C", "D")
values <- c(10, 25, 15, 30)

# Create the bar chart
barplot(values, 
        names.arg = categories,
        main = "Simple Bar Chart",
        xlab = "Categories",
        ylab = "Values",
        col = "skyblue",
        border = "black")

# Save the plot as a PNG file
png("barchart.png")
barplot(values, 
        names.arg = categories,
        main = "Simple Bar Chart",
        xlab = "Categories",
        ylab = "Values",
        col = "skyblue",
        border = "black")
dev.off()