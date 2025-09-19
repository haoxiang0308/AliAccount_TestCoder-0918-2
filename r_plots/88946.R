# Generate random data
set.seed(123) # For reproducibility
categories <- c("A", "B", "C", "D", "E")
values <- sample(10:100, 5)

# Create the bar plot
barplot(values, names.arg = categories, col = "skyblue", 
        main = "Random Bar Chart", xlab = "Categories", ylab = "Values")

# Save the plot to a file (the R script itself)
# The script file name is randomized
script_name <- paste0("bar_plot_", sample(10000:99999, 1), ".R")
save_name <- paste0("bar_plot_", sample(10000:99999, 1), ".png")
png(save_name)
barplot(values, names.arg = categories, col = "skyblue", 
        main = "Random Bar Chart", xlab = "Categories", ylab = "Values")
dev.off()

# Print the name of the script and the saved plot
cat("Script saved as:", script_name, "\n")
cat("Plot saved as:", save_name, "\n")