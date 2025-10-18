# R script to create a scatter plot and save it with a random filename

# Generate random data for the scatter plot
set.seed(42)  # For reproducible results
x <- rnorm(100)  # 100 random x values from normal distribution
y <- 2 * x + rnorm(100, sd = 0.5)  # y values with some correlation to x

# Create a random filename
random_string <- paste(sample(c(letters, LETTERS, 0:9), 10, replace = TRUE), collapse = "")
filename <- paste0("scatter_plot_", random_string, ".png")

# Create the scatter plot
png(filename, width = 800, height = 600)  # Create PNG device
plot(x, y, 
     main = "Scatter Plot of Random Data", 
     xlab = "X Values", 
     ylab = "Y Values", 
     pch = 19,  # Solid circles
     col = rgb(0.2, 0.4, 0.8, alpha = 0.6),  # Semi-transparent blue points
     cex = 1.2)  # Point size

# Add a trend line
abline(lm(y ~ x), col = "red", lwd = 2)

# Close the PNG device to save the file
dev.off()

cat("Scatter plot saved as:", filename, "\n")