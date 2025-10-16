# R script to create a scatter plot and save it to a file
# Using built-in mtcars dataset

# Create the scatter plot
plot(mtcars$wt, mtcars$mpg, 
     main="Scatter Plot: Weight vs MPG", 
     xlab="Weight (1000 lbs)", 
     ylab="Miles per Gallon",
     pch=19, # solid circles
     col="blue")

# Save the plot to a PNG file
png("scatter_plot_output.png", width=800, height=600)
plot(mtcars$wt, mtcars$mpg, 
     main="Scatter Plot: Weight vs MPG", 
     xlab="Weight (1000 lbs)", 
     ylab="Miles per Gallon",
     pch=19, # solid circles
     col="blue")
dev.off()

cat("Scatter plot saved to scatter_plot_output.png\n")