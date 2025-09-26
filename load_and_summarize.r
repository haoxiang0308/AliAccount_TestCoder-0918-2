# Load a CSV file and print summary statistics
#
# This script demonstrates basic data loading and summarization in R.
# It assumes the existence of a CSV file named 'data.csv' in the working directory.
# The script reads the file and prints a statistical summary of its contents.

# Load the data from the CSV file
# The header argument is set to TRUE, assuming the first row contains column names.
# The file 'data.csv' should be present in the current working directory.
data <- read.csv("data.csv", header = TRUE)

# Print the first few rows of the dataframe to inspect its structure
print("First 6 rows of the dataset:")
print(head(data))

# Print a comprehensive summary of the dataset
# This includes min, max, mean, median, 1st and 3rd quartiles for numeric columns,
# and frequency counts for factor/columns.
print("Summary statistics for the dataset:")
print(summary(data))