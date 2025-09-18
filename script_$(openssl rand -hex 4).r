# R Script to Load CSV and Print Summary Statistics
# Generate a random CSV file name
csv_file <- "sample_data.csv"

# Check if the CSV file exists, if not create sample data
if (!file.exists(csv_file)) {
  # Create sample data
  set.seed(123) # For reproducibility
  sample_data <- data.frame(
    ID = 1:100,
    Age = sample(18:80, 100, replace = TRUE),
    Income = sample(20000:150000, 100, replace = TRUE),
    Score = rnorm(100, mean = 75, sd = 10)
  )
  
  # Write sample data to CSV
  write.csv(sample_data, csv_file, row.names = FALSE)
  cat("Created sample CSV file:", csv_file, "\n")
}

# Load the CSV file
data <- read.csv(csv_file)

# Print summary statistics
cat("Summary Statistics:\n")
print(summary(data))

# Print structure of the data
cat("\nData Structure:\n")
print(str(data))

# Print first few rows
cat("\nFirst few rows:\n")
print(head(data))