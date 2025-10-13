import pandas as pd
import random
import string

# Create a sample DataFrame
data = {
    'Name': ['Alice', 'Bob', 'Charlie', 'David', 'Eva'],
    'Age': [25, 30, 35, 40, 22],
    'City': ['New York', 'London', 'Paris', 'Tokyo', 'Sydney']
}
df = pd.DataFrame(data)

# Filter the DataFrame (example: Age > 25)
filtered_df = df[df['Age'] > 25]

# Generate a random filename
random_filename = 'filtered_data_' + ''.join(random.choices(string.ascii_lowercase + string.digits, k=8)) + '.py'

# Save the filtered DataFrame to the randomly named .py file
with open(random_filename, 'w') as f:
    f.write("# Filtered DataFrame\n")
    f.write("import pandas as pd\n\n")
    # Convert DataFrame to a format suitable for Python code
    f.write("filtered_data = ")
    f.write(filtered_df.to_csv(sep=',', header=True, index=False))
    f.write("\n\n# Convert string representation back to a DataFrame if needed\n")
    f.write("# df_from_file = pd.read_csv(StringIO(filtered_data))\n")

print(f"Filtered DataFrame saved to {random_filename}")
print(filtered_df)
