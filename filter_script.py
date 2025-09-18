import pandas as pd
import random
import string

# Create a sample DataFrame
data = {
    'Name': ['Alice', 'Bob', 'Charlie', 'David', 'Eva'],
    'Age': [25, 30, 35, 28, 22],
    'City': ['New York', 'London', 'Paris', 'Tokyo', 'Berlin'],
    'Salary': [50000, 60000, 70000, 55000, 45000]
}

df = pd.DataFrame(data)
print("Original DataFrame:")
print(df)

# Filter the DataFrame (example: people older than 25)
filtered_df = df[df['Age'] > 25]
print("\nFiltered DataFrame (Age > 25):")
print(filtered_df)

# Save to a randomly named .py file
random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
filename = f"{random_name}.py"

# Create the content for the new file
file_content = f"""# Filtered DataFrame Results
import pandas as pd

# Original data
data = {data}

# Create DataFrame
df = pd.DataFrame(data)

# Apply filter (Age > 25)
filtered_df = df[df['Age'] > 25]

# Display results
print("Filtered DataFrame:")
print(filtered_df)

# Access specific results
if not filtered_df.empty:
    print("\\nFirst match:")
    print(filtered_df.iloc[0]['Name'], filtered_df.iloc[0]['Age'])
"""

# Write to the file
with open(filename, 'w') as f:
    f.write(file_content)

print(f"\nResults saved to {filename}")