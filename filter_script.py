import pandas as pd
import random
import string

# Create a sample DataFrame
data = {
    'name': ['Alice', 'Bob', 'Charlie', 'David', 'Eve'],
    'age': [25, 32, 18, 47, 22],
    'city': ['New York', 'London', 'Paris', 'Tokyo', 'Berlin']
}
df = pd.DataFrame(data)

print("Original DataFrame:")
print(df)

# Filter the DataFrame (example: people older than 21)
filtered_df = df[df['age'] > 21]

print("\nFiltered DataFrame (age > 21):")
print(filtered_df)

# Generate a random filename
random_filename = ''.join(random.choices(string.ascii_lowercase, k=10)) + '.py'

# Save the filtered DataFrame as a Python script that can recreate it
script_content = f"""
import pandas as pd

# Recreate the filtered DataFrame
data = {{
    'name': {filtered_df['name'].tolist()},
    'age': {filtered_df['age'].tolist()},
    'city': {filtered_df['city'].tolist()}
}}
filtered_df = pd.DataFrame(data)

print("Recreated filtered DataFrame:")
print(filtered_df)
"""

# Write the script to the randomly named file
with open(random_filename, 'w') as f:
    f.write(script_content)

print(f"\nPython script to recreate the filtered DataFrame saved to: {random_filename}")