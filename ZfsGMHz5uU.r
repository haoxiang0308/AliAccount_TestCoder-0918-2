# R Script to Load CSV and Print Summary Statistics
# Generate random data if file doesn't exist, otherwise load file

# Generate a sample dataset if iris.csv doesn't exist
if (!file.exists("iris.csv")) {
  # Use built-in iris dataset as example
  write.csv(iris, "iris.csv", row.names = FALSE)
  cat("Created sample iris.csv file\n")
}

# Load the CSV file
data <- read.csv("iris.csv")

# Print summary statistics
print("Summary Statistics:")
print(summary(data))

# Print structure of the data
print("Data Structure:")
print(str(data))

# Print first few rows
print("First 6 rows:")
print(head(data))