import pandas as pd
import random
import string
import os

def generate_random_filename(extension=".py"):
    """Generate a random filename with the given extension."""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}{extension}"

def filter_and_save_dataframe():
    # Create a sample DataFrame
    data = {
        'Name': ['Alice', 'Bob', 'Charlie', 'David', 'Eve', 'Frank', 'Grace', 'Henry'],
        'Age': [25, 30, 35, 28, 32, 27, 31, 29],
        'City': ['New York', 'London', 'Paris', 'Tokyo', 'Sydney', 'Berlin', 'Rome', 'Madrid'],
        'Salary': [50000, 60000, 70000, 55000, 65000, 52000, 68000, 58000]
    }
    
    df = pd.DataFrame(data)
    print("Original DataFrame:")
    print(df)
    print("\n" + "="*50 + "\n")
    
    # Filter the DataFrame (e.g., people older than 29)
    filtered_df = df[df['Age'] > 29]
    print("Filtered DataFrame (Age > 29):")
    print(filtered_df)
    print("\n" + "="*50 + "\n")
    
    # Generate a random filename
    random_filename = generate_random_filename()
    print(f"Saving filtered DataFrame to: {random_filename}")
    
    # Save the filtered DataFrame to the randomly named .py file
    with open(random_filename, 'w') as file:
        file.write("# Filtered DataFrame saved to this file\n")
        file.write("import pandas as pd\n\n")
        file.write("# Data as a dictionary\n")
        file.write(f"filtered_data = {filtered_df.to_dict('records')}\n\n")
        file.write("# Convert to DataFrame\n")
        file.write("filtered_df = pd.DataFrame(filtered_data)\n\n")
        file.write("print('Filtered DataFrame:')\n")
        file.write("print(filtered_df)\n")
    
    print(f"Successfully saved filtered DataFrame to {random_filename}")
    return random_filename

if __name__ == "__main__":
    saved_file = filter_and_save_dataframe()
    print(f"\nRandomly named file created: {saved_file}")