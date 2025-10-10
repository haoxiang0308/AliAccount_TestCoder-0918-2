# Load the CSV file
data <- read.csv("data.csv")

# Print the first few rows
print("First 6 rows:")
print(head(data))

# Print summary statistics
print("Summary statistics:")
print(summary(data))

# Print the structure of the data
print("Data structure:")
print(str(data))