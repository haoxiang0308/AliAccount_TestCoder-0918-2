import pandas as pd
import random
import string

def generate_random_filename(length=10, prefix="filtered_data_", suffix=".py"):
    """Generates a random filename."""
    random_chars = ''.join(random.choices(string.ascii_lowercase + string.digits, k=length))
    return f"{prefix}{random_chars}{suffix}"

# Create a sample DataFrame
data = {
    'Name': ['Alice', 'Bob', 'Charlie', 'David', 'Eve'],
    'Age': [25, 30, 35, 30, 22],
    'City': ['New York', 'London', 'Paris', 'London', 'Tokyo']
}
df = pd.DataFrame(data)

# Filter the DataFrame (example: Age > 25)
filtered_df = df[df['Age'] > 25]

# Generate a random filename
random_filename = generate_random_filename()

# Save the filtered DataFrame to the randomly named Python file
# This example saves the DataFrame as a string representation in the Python file.
with open(random_filename, 'w') as f:
    f.write("# Filtered DataFrame\n")
    f.write("import pandas as pd\n\n")
    f.write(f"filtered_data = {filtered_df.to_dict(orient='records')}\n")
    f.write("df = pd.DataFrame(filtered_data)\n")

print(f"Filtered DataFrame saved to {random_filename}")
print(df[df['Age'] > 25])