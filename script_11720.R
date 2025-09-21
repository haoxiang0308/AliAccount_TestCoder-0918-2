# R script to load CSV and print summary statistics

# Load the data
csv_file <- "sample_data.csv"

# Check if CSV file exists
if (!file.exists(csv_file)) {
  stop(paste("CSV file", csv_file, "not found!"))
}

# Load the data
data <- read.csv(csv_file)

# Print summary statistics
print("Summary Statistics:")
print(summary(data))

# Print structure of the data
print("Data Structure:")
str(data)