# R script to create a scatter plot and save it with a random filename

# Generate random data for the scatter plot
set.seed(sample(1:10000, 1))  # Set a random seed for variety
x <- rnorm(100)  # 100 random x values from normal distribution
y <- rnorm(100)  # 100 random y values from normal distribution

# Create the scatter plot
plot(x, y, 
     main = "Scatter Plot", 
     xlab = "X Values", 
     ylab = "Y Values",
     pch = 19,  # solid circles
     col = "blue")

# Generate a random filename
random_name <- paste0("scatter_plot_", sample(1000:9999, 1), ".png")

# Save the plot as a PNG file
png(random_name, width = 800, height = 600)
plot(x, y, 
     main = "Scatter Plot", 
     xlab = "X Values", 
     ylab = "Y Values",
     pch = 19,
     col = "blue")
dev.off()

cat("Scatter plot saved as:", random_name, "\n")