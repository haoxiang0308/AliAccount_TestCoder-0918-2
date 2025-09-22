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

# Generate a random filename
def generate_random_filename(length=10):
    letters = string.ascii_lowercase
    random_string = ''.join(random.choice(letters) for i in range(length))
    return f"{random_string}.py"

# Generate random filename
filename = generate_random_filename()
print(f"\nSaving to file: {filename}")

# Save the filtered DataFrame to the random .py file
# We'll save it as Python code that recreates the filtered DataFrame
with open(filename, 'w') as f:
    f.write("import pandas as pd\n\n")
    f.write("# Filtered DataFrame\n")
    f.write("data = {\n")
    for col in filtered_df.columns:
        f.write(f"    '{col}': {filtered_df[col].tolist()},\n")
    f.write("}\n")
    f.write("filtered_df = pd.DataFrame(data)\n")
    f.write("print(filtered_df)\n")

print(f"File {filename} has been created successfully!")