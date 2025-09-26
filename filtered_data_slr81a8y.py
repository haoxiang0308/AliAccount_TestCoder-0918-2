# This script contains the filtered DataFrame
import pandas as pd

# Filtered data
data = [{'Name': 'Bob', 'Age': 30, 'City': 'London'}, {'Name': 'Charlie', 'Age': 35, 'City': 'Paris'}, {'Name': 'David', 'Age': 28, 'City': 'Tokyo'}]

# Converted back to a DataFrame
filtered_df = pd.DataFrame(data)
print(filtered_df)
