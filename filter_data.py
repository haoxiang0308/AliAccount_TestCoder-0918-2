import pandas as pd
import random
import string

# Create a sample DataFrame
data = {
    'Name': ['Alice', 'Bob', 'Charlie', 'David', 'Eve'],
    'Age': [25, 32, 18, 47, 22],
    'City': ['New York', 'London', 'Paris', 'Tokyo', 'Berlin']
}
df = pd.DataFrame(data)

print("Original DataFrame:")
print(df)

# Filter the DataFrame (e.g., select rows where Age > 21)
filtered_df = df[df['Age'] > 21]

print("\nFiltered DataFrame (Age > 21):")
print(filtered_df)

# Generate a random filename
random_filename = ''.join(random.choices(string.ascii_letters + string.digits, k=8)) + '.py'

# Save the filtered DataFrame to a new Python file
# For demonstration, we'll just save the DataFrame itself as a string representation
with open(random_filename, 'w') as f:
    f.write(f"# This file was generated randomly: {random_filename}\n")
    f.write(f"filtered_data = {filtered_df.to_dict('records')}\n")

print(f"\nFiltered data saved to: {random_filename}")
