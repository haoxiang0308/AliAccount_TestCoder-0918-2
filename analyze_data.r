# Load CSV file and print summary statistics
# Read the CSV file (assuming it's named 'data.csv' in the current directory)
# You can change the filename as needed

# Load the data
data <- read.csv("data.csv")

# Print the first few rows of the data
print("First 6 rows of the dataset:")
print(head(data))

# Print summary statistics
print("Summary statistics:")
print(summary(data))

# Print structure of the data
print("Data structure:")
print(str(data))

# Print dimensions of the data
print(paste("Dataset dimensions:", dim(data)[1], "rows and", dim(data)[2], "columns"))

# If the dataset has numeric columns, print additional statistics
numeric_cols <- sapply(data, is.numeric)
if(any(numeric_cols)) {
  print("Additional statistics for numeric columns:")
  print(sapply(data[numeric_cols], function(x) c(
    Mean = mean(x, na.rm = TRUE),
    Median = median(x, na.rm = TRUE),
    SD = sd(x, na.rm = TRUE),
    Min = min(x, na.rm = TRUE),
    Max = max(x, na.rm = TRUE)
  )))
}