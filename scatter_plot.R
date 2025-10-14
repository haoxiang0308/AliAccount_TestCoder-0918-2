

# Generate some random data
set.seed(42) # For reproducibility
x <- rnorm(100)
y <- 2 * x + rnorm(100, sd = 0.5)

# Generate a random filename using a random number
random_filename <- paste0("scatter_plot_", sample(10000:99999, 1), ".png")

# Create the scatter plot and save it
png(filename = random_filename, width = 800, height = 600)
plot(x, y, main = "Scatter Plot of Random Data", xlab = "X values", ylab = "Y values", pch = 19, col = "blue")
dev.off()

cat("Scatter plot saved as:", random_filename, "\n")