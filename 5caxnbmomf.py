# Filtered DataFrame
import pandas as pd

# Data dictionary
data = {
    'Name': ['Bob', 'David'],
    'Age': [32, 47],
    'City': ['London', 'Tokyo'],
    'Salary': [85000, 120000],
}

# Create DataFrame
filtered_df = pd.DataFrame(data)
print(filtered_df)
