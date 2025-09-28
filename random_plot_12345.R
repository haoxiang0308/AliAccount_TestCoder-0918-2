# R script to create a bar plot and save it

# Sample data
categories <- c("A", "B", "C", "D")
values <- c(10, 15, 7, 12)

# Create the bar plot
barplot(values, 
        names.arg = categories,
        main = "Sample Bar Plot",
        xlab = "Categories",
        ylab = "Values",
        col = "lightblue",
        border = "black")

# Save the plot as a PNG file
# You can change the filename and dimensions as needed
png("bar_plot.png", width = 800, height = 600)
barplot(values, 
        names.arg = categories,
        main = "Sample Bar Plot",
        xlab = "Categories",
        ylab = "Values",
        col = "lightblue",
        border = "black")
dev.off()  # Close the PNG device to save the file

cat("Bar plot created and saved as 'bar_plot.png'\n")