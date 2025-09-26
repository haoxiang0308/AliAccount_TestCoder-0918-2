import pandas as pd
import random
import string

def generate_random_filename():
    """Generates a random filename with a .py extension."""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def create_and_filter_data():
    """Creates a sample DataFrame, filters it, and saves the script to a random .py file."""
    # Sample data
    data = {
        'Name': ['Alice', 'Bob', 'Charlie', 'David', 'Eve'],
        'Age': [25, 30, 35, 40, 22],
        'City': ['New York', 'London', 'Paris', 'Tokyo', 'Berlin']
    }
    df = pd.DataFrame(data)

    # Filter the DataFrame (e.g., Age > 25)
    filtered_df = df[df['Age'] > 25]

    # Generate the random filename for the script
    script_filename = generate_random_filename()

    # The content of the script to be saved
    script_content = f'''import pandas as pd

# Generated DataFrame
data = {data}
df = pd.DataFrame(data)

# Filtered DataFrame (Age > 25)
filtered_df = df[df['Age'] > 25]

print("Filtered DataFrame:")
print(filtered_df)
'''

    # Write the script content to the randomly named file
    with open(script_filename, 'w') as f:
        f.write(script_content)

    print(f"Script saved to {script_filename}")
    print("\nFiltered DataFrame:")
    print(filtered_df)

if __name__ == "__main__":
    create_and_filter_data()
