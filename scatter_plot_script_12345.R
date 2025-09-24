# R script to create a scatter plot and save it to a file
# Generate some random data
set.seed(42) # For reproducible results
x <- rnorm(100)
y <- rnorm(100)

# Create the scatter plot
plot(x, y, main="Scatter Plot", xlab="X-axis", ylab="Y-axis")

# Save the plot to a file
# Using png format as an example
png("scatter_plot_output.png")
plot(x, y, main="Scatter Plot", xlab="X-axis", ylab="Y-axis")
dev.off() # Turn off the graphics device to save the file

print("Scatter plot saved as 'scatter_plot_output.png'")