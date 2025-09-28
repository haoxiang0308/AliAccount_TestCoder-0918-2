import pandas as pd
import random
import string
import os

def generate_random_filename(ext='py'):
    """Generate a random filename with the specified extension."""
    name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{name}.{ext}"

def create_and_save_filtered_script():
    """Create the filtering script and save it to a random .py filename."""
    # Define the content of the script to be generated
    script_content = '''import pandas as pd

# Sample DataFrame
data = {
    'Name': ['Alice', 'Bob', 'Charlie', 'David', 'Eva'],
    'Age': [25, 30, 35, 30, 22],
    'City': ['New York', 'London', 'Paris', 'London', 'Tokyo']
}
df = pd.DataFrame(data)

# Filter the DataFrame: Age > 25 and City is London
filtered_df = df[(df['Age'] > 25) & (df['City'] == 'London')]

print("Filtered DataFrame:")
print(filtered_df)

# Optionally, save the filtered DataFrame to a CSV
# filtered_df.to_csv('filtered_output.csv', index=False)
'''

    # Generate a random filename
    random_filename = generate_random_filename()

    # Write the script content to the randomly named file
    with open(random_filename, 'w') as f:
        f.write(script_content)

    print(f"Filtering script generated and saved as: {random_filename}")
    return random_filename

if __name__ == "__main__":
    filename = create_and_save_filtered_script()
    print(f"File created: {filename}")