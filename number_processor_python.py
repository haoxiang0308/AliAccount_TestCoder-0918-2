import random

def process_numbers(numbers):
    """Process a list of numbers by squaring each number and keeping only those greater than 10"""
    return [x * x for x in numbers if x * x > 10]

# Create a list of sample numbers
numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]

# Process the numbers
processed_numbers = process_numbers(numbers)

# Generate a random file name
random_file_name = f"processed_numbers_{random.randint(10000, 99999)}.txt"

# Save the processed numbers to the file
with open(random_file_name, 'w') as f:
    for number in processed_numbers:
        f.write(f"{number}\n")

print(f"Processed numbers: {processed_numbers}")
print(f"Results saved to: {random_file_name}")