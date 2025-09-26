import pandas as pd
import random
import string

# Create or load your DataFrame here
# For example:
# df = pd.read_csv('your_data.csv')

# Example DataFrame
df = pd.DataFrame({
    'A': [1, 2, 3, 4, 5],
    'B': ['x', 'y', 'z', 'x', 'y'],
    'C': [10, 20, 30, 40, 50]
})

# Filter the DataFrame
filtered_df = df[df['A'] > 2]  # Example filter

# Generate a random filename
random_filename = 'filtered_data_' + ''.join(random.choices(string.ascii_letters + string.digits, k=8)) + '.py'

# Save the filtered DataFrame to the randomly named .py file
with open(random_filename, 'w') as f:
    f.write("# Filtered DataFrame\n")
    f.write("import pandas as pd\n\n")
    f.write(f"filtered_data = {filtered_df.to_dict(orient='records')}\n")

print(f"Filtered DataFrame saved to {random_filename}")