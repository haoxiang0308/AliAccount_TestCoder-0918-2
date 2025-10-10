# Load required library
library(readr)

# Load the CSV file (assuming it's named 'data.csv' in the current directory)
# Replace 'data.csv' with the path to your actual data file
data <- read_csv('data.csv')

# Print summary statistics
print(summary(data))