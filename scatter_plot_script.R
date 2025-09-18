# Generate random data
set.seed(123) # For reproducibility
x <- rnorm(100, mean = 50, sd = 10)
y <- 2 * x + rnorm(100, mean = 0, sd = 5)

# Create a random filename
random_name <- paste0("scatter_plot_", sample(10000:99999, 1), ".png")

# Plot the scatter diagram
png(random_name)
plot(x, y, main="Scatter Plot", xlab="X Variable", ylab="Y Variable", pch=19)
dev.off()

# Print the name of the created file
cat("Scatter plot saved as:", random_name, "\n")