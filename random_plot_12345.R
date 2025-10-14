# R script to create a bar plot and save it

# Sample data
categories <- c("A", "B", "C", "D")
values <- c(3, 7, 2, 5)

# Create the bar plot
barplot(values, names.arg = categories, main = "Sample Bar Plot", xlab = "Category", ylab = "Value")

# Save the plot as a PNG file
png("bar_plot_output.png")
barplot(values, names.arg = categories, main = "Sample Bar Plot", xlab = "Category", ylab = "Value")
dev.off()

print("Bar plot created and saved as bar_plot_output.png")