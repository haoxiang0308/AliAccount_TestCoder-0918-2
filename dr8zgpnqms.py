# Filtered DataFrame saved to this file

import pandas as pd

# Data for the filtered DataFrame
filtered_data = [{'Name': 'Bob', 'Age': 30, 'City': 'London', 'Salary': 60000}, {'Name': 'Charlie', 'Age': 35, 'City': 'Paris', 'Salary': 70000}, {'Name': 'Frank', 'Age': 32, 'City': 'Berlin', 'Salary': 65000}, {'Name': 'Grace', 'Age': 29, 'City': 'Madrid', 'Salary': 58000}, {'Name': 'Henry', 'Age': 34, 'City': 'Rome', 'Salary': 68000}]

# Create DataFrame from the saved data
filtered_df = pd.DataFrame(filtered_data)

print('Filtered DataFrame:')
print(filtered_df)
