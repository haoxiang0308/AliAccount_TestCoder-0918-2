# R script to create a scatter plot and save with a random filename

# Generate random data for the scatter plot
set.seed(Sys.time())  # Use current time as seed for randomness
n <- 100
x <- rnorm(n)
y <- 2 * x + rnorm(n, sd = 0.5)  # Linear relationship with some noise

# Create a random filename using current time converted to numeric
random_filename <- paste0("scatter_plot_", as.integer(runif(1, min=10000, max=99999)), ".png")

# Create the scatter plot
png(random_filename, width = 800, height = 600)
plot(x, y, 
     main = "Scatter Plot of Random Data", 
     xlab = "X Values", 
     ylab = "Y Values",
     pch = 19,  # solid circles
     col = "blue",
     cex = 0.8)  # size of points

# Add a regression line
abline(lm(y ~ x), col = "red", lwd = 2)

# Add grid
grid(col = "lightgray", lty = "dotted")

dev.off()

cat("Scatter plot saved as:", random_filename, "\n")