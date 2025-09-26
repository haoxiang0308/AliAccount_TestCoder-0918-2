import pandas as pd

# Generated DataFrame
data = {'Name': ['Alice', 'Bob', 'Charlie', 'David', 'Eve'], 'Age': [25, 30, 35, 40, 22], 'City': ['New York', 'London', 'Paris', 'Tokyo', 'Berlin']}
df = pd.DataFrame(data)

# Filtered DataFrame (Age > 25)
filtered_df = df[df['Age'] > 25]

print("Filtered DataFrame:")
print(filtered_df)
