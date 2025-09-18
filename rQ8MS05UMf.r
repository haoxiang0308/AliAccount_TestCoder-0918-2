# R Script to Load CSV and Print Summary Statistics

# Load necessary library
# install.packages("readr") # Uncomment if you need to install the package
library(readr)

# Load the CSV file (replace 'data.csv' with your actual file path)
# For this example, we'll create a sample dataset
data <- data.frame(
  ID = 1:100,
  Age = sample(18:80, 100, replace = TRUE),
  Income = sample(20000:100000, 100, replace = TRUE),
  Score = rnorm(100, mean = 75, sd = 10)
)

# Save the sample data to a CSV file
write.csv(data, "sample_data.csv", row.names = FALSE)

# Load the CSV file
df <- read.csv("sample_data.csv")

# Print summary statistics
print("Summary Statistics:")
print(summary(df))

# Print structure of the data
print("Data Structure:")
print(str(df))

# Print first few rows
print("First 6 rows:")
print(head(df))