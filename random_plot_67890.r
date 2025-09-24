# R script to create a bar plot and save it

# Create sample data
categories <- c("A", "B", "C", "D")
values <- c(10, 15, 7, 12)

# Create the bar plot
barplot(values, 
        names.arg = categories,
        main = "Sample Bar Plot",
        xlab = "Categories",
        ylab = "Values",
        col = "lightblue")

# Save the plot as a PNG file
png("my_barplot.png")
barplot(values, 
        names.arg = categories,
        main = "Sample Bar Plot",
        xlab = "Categories",
        ylab = "Values",
        col = "lightblue")
dev.off()

cat("Bar plot created and saved as my_barplot.png\n")