import pandas as pd
import random
import string
import os

# Create a sample DataFrame
data = {
    'Name': ['Alice', 'Bob', 'Charlie', 'David', 'Eva'],
    'Age': [25, 30, 35, 28, 22],
    'City': ['New York', 'London', 'Paris', 'Tokyo', 'Sydney'],
    'Salary': [50000, 60000, 70000, 55000, 45000]
}

df = pd.DataFrame(data)

# Filter the DataFrame (e.g., people older than 25)
filtered_df = df[df['Age'] > 25]

# Generate a random filename with .py extension
random_filename = 'filtered_data_' + ''.join(random.choices(string.ascii_lowercase + string.digits, k=8)) + '.py'

# Create the content for the new Python file
script_content = f'''# This script was randomly generated
import pandas as pd

# Filtered DataFrame
data = {filtered_df.to_dict('records')}

# Create DataFrame from filtered data
filtered_df = pd.DataFrame(data)

print("Filtered DataFrame:")
print(filtered_df)

# Additional processing can be done here
'''

# Write the content to the randomly named file
with open(random_filename, 'w') as file:
    file.write(script_content)

print(f"Filtered DataFrame saved to: {random_filename}")
print("Content of the filtered DataFrame:")
print(filtered_df)