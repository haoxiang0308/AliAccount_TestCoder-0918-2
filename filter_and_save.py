import pandas as pd
import random
import string

# Create a sample DataFrame
data = {
    'name': ['Alice', 'Bob', 'Charlie', 'David', 'Eva'],
    'age': [25, 30, 35, 28, 22],
    'city': ['New York', 'London', 'Paris', 'Tokyo', 'Berlin']
}
df = pd.DataFrame(data)

# Filter the DataFrame (e.g., people older than 25)
filtered_df = df[df['age'] > 25]

# Generate a random filename
random_filename = ''.join(random.choices(string.ascii_lowercase, k=10)) + '.py'

# Save the filtered DataFrame to the random .py file
with open(random_filename, 'w') as f:
    f.write(f"""
import pandas as pd

# Filtered DataFrame (age > 25)
data = {filtered_df.to_dict('records')}

filtered_df = pd.DataFrame(data)

print("Filtered DataFrame:")
print(filtered_df)
""")

print(f"DataFrame filtered and saved to {random_filename}")