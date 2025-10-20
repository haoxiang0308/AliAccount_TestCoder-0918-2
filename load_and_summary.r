# Load a CSV file and print summary statistics

# Specify the path to your CSV file
csv_file_path <- "your_data.csv"

# Load the CSV file into a data frame
data <- read.csv(csv_file_path)

# Print the first few rows of the data frame
print("First few rows of the data:")
print(head(data))

# Print summary statistics
print("Summary statistics:")
print(summary(data))

# Print the structure of the data
print("Structure of the data:")
print(str(data))