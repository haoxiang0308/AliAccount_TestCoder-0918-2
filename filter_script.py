import pandas as pd
import random
import string

# Create a sample DataFrame
data = {
    'name': ['Alice', 'Bob', 'Charlie', 'David', 'Eva'],
    'age': [25, 30, 35, 28, 22],
    'city': ['New York', 'London', 'Paris', 'Tokyo', 'Berlin'],
    'salary': [50000, 60000, 70000, 55000, 45000]
}

df = pd.DataFrame(data)
print("Original DataFrame:")
print(df)

# Filter the DataFrame (example: people older than 25 with salary > 50000)
filtered_df = df[(df['age'] > 25) & (df['salary'] > 50000)]

print("\nFiltered DataFrame (age > 25 and salary > 50000):")
print(filtered_df)

# Generate a random filename
def generate_random_filename():
    letters = string.ascii_lowercase
    random_string = ''.join(random.choice(letters) for i in range(10))
    return f"{random_string}.py"

# Save this script to a randomly named .py file
random_filename = generate_random_filename()

# Get the content of this script
with open(__file__, 'r') as f:
    script_content = f.read()

# Write the content to the new random file
with open(random_filename, 'w') as f:
    f.write(script_content)

print(f"\nSaving this script as: {random_filename}")