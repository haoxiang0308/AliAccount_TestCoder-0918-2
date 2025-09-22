# Load necessary library
# install.packages("readr") # Uncomment if you need to install the package
library(readr)

# Load the CSV file (replace 'data.csv' with your actual file path)
# For this example, we'll create a sample dataset
data <- data.frame(
  x = rnorm(100),
  y = rnorm(100),
  category = sample(c("A", "B", "C"), 100, replace = TRUE)
)

# Save sample data to CSV for demonstration
write.csv(data, "sample_data.csv", row.names = FALSE)

# Load the CSV file
loaded_data <- read_csv("sample_data.csv")

# Print summary statistics
print("Summary Statistics:")
print(summary(loaded_data))

# Additional statistics
print("Standard Deviations:")
print(sapply(loaded_data[, sapply(loaded_data, is.numeric)], sd))

print("Structure of the data:")
str(loaded_data)