import pandas as pd
import random
import string

# Create a sample DataFrame
data = {
    'Name': ['Alice', 'Bob', 'Charlie', 'David', 'Eve'],
    'Age': [25, 30, 35, 40, 45],
    'City': ['New York', 'London', 'Paris', 'Tokyo', 'Sydney']
}
df = pd.DataFrame(data)

# Filter the DataFrame (example: Age > 30)
filtered_df = df[df['Age'] > 30]

# Generate a random filename
random_filename = 'filtered_data_' + ''.join(random.choices(string.ascii_lowercase + string.digits, k=8)) + '.py'

# Save the filtered DataFrame to the randomly named file
# Note: Saving as .py is unusual; CSV or Pickle are more common.
# This script saves the DataFrame creation code to the new file.
with open(random_filename, 'w') as f:
    f.write("# Filtered DataFrame saved as Python code\n")
    f.write("import pandas as pd\n\n")
    f.write(f"filtered_data = {filtered_df.to_dict('records')}\n")
    f.write("df = pd.DataFrame(filtered_data)\n")

print(f"Filtered DataFrame saved to {random_filename}")