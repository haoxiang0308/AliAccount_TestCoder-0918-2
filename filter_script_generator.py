import pandas as pd
import random
import string
import os

def generate_random_filename(suffix='.py'):
    """Generates a random filename with a given suffix."""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}{suffix}"

def create_filter_script():
    """Creates a Python script that filters a DataFrame and saves it."""
    script_content = '''import pandas as pd

# Sample DataFrame
data = {
    'Name': ['Alice', 'Bob', 'Charlie', 'David', 'Eve'],
    'Age': [25, 30, 35, 30, 22],
    'City': ['New York', 'London', 'Paris', 'New York', 'Tokyo']
}
df = pd.DataFrame(data)

# Filter the DataFrame (example: Age > 25)
filtered_df = df[df['Age'] > 25]

# Save the filtered DataFrame to a new CSV file
filtered_df.to_csv('filtered_output.csv', index=False)

print("Filtered DataFrame saved to 'filtered_output.csv'")
print(filtered_df)
'''

    # Generate a random filename for the new script
    random_script_name = generate_random_filename()

    # Write the script content to the new file
    with open(random_script_name, 'w') as f:
        f.write(script_content)

    print(f"New filter script created: {random_script_name}")
    return random_script_name

if __name__ == "__main__":
    new_script_name = create_filter_script()
    print(f"Execution completed. New script is at: {os.path.abspath(new_script_name)}")
