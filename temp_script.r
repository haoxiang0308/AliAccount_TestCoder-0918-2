# R script to load CSV and print summary statistics
# Generate a random file name
random_name <- paste0("script_", sample(10000:99999, 1), ".r")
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
print(str(data))

# Save this script to a randomly named file
script_content <- readLines("temp_script.r")
writeLines(script_content, random_name)
print(paste("Script saved as:", random_name))