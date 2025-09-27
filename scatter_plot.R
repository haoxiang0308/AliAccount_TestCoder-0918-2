# Script to generate a scatter plot and save it to a file with a random name

# Load required library (usually comes with base R, but explicitly loading)
# library(graphics) # Not needed as plot() is in base

# Generate random data
set.seed(42)  # For reproducibility, can be removed for true randomness
x <- rnorm(100) # 100 random numbers for x-axis
y <- rnorm(100) # 100 random numbers for y-axis

# Create the scatter plot
plot(x, y, main="Scatter Plot of Random Data", xlab="X Variable", ylab="Y Variable")

# Generate a random filename
random_filename <- paste0("scatter_plot_", sample(1000:9999, 1), ".png")

# Save the plot to the file
png(filename = random_filename, width = 800, height = 600)
plot(x, y, main="Scatter Plot of Random Data", xlab="X Variable", ylab="Y Variable")
dev.off() # Close the graphics device

cat("Scatter plot saved to file:", random_filename, "\n")