# Filtered DataFrame Results
import pandas as pd

# Original data
data = {'Name': ['Alice', 'Bob', 'Charlie', 'David', 'Eva'], 'Age': [25, 30, 35, 28, 22], 'City': ['New York', 'London', 'Paris', 'Tokyo', 'Berlin'], 'Salary': [50000, 60000, 70000, 55000, 45000]}

# Create DataFrame
df = pd.DataFrame(data)

# Apply filter (Age > 25)
filtered_df = df[df['Age'] > 25]

# Display results
print("Filtered DataFrame:")
print(filtered_df)

# Access specific results
if not filtered_df.empty:
    print("\nFirst match:")
    print(filtered_df.iloc[0]['Name'], filtered_df.iloc[0]['Age'])
