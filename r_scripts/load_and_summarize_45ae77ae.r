# Load a CSV file and print summary statistics
# Assumes the CSV file path is provided as an argument or hardcoded

# Example: Load a CSV file named 'data.csv' in the current working directory
# Replace 'data.csv' with the path to your actual file
file_path <- "data.csv"

# Load the data
data <- read.csv(file_path)

# Print the summary statistics
print(summary(data))