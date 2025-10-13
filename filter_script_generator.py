import pandas as pd
import random
import string
import os

# Create a sample DataFrame
data = {
    'Name': ['Alice', 'Bob', 'Charlie', 'David', 'Eve'],
    'Age': [25, 30, 35, 30, 22],
    'City': ['New York', 'London', 'Paris', 'New York', 'Tokyo']
}
df = pd.DataFrame(data)

# Filter the DataFrame: e.g., Age greater than 25
filtered_df = df[df['Age'] > 25]

# Generate a random filename
random_filename = "filtered_data_" + ''.join(random.choices(string.ascii_lowercase + string.digits, k=8)) + ".py"

# Content for the new Python file
file_content = f"""# This file was generated automatically.
# Filtered DataFrame based on Age > 25.

import pandas as pd

data = {filtered_df.to_dict('records')}
df_filtered = pd.DataFrame(data)

print("Filtered DataFrame:")
print(df_filtered)
"""

# Write the content to the randomly named file
with open(random_filename, 'w') as file:
    file.write(file_content)

print(f"Script created: {{random_filename}}")
print("Content:")
print(file_content)
