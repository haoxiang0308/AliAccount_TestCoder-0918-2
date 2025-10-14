# Simulating the F# program logic using Python

import random
import string
from datetime import datetime

# Function to process a list of numbers: calculate sum, count, and filter evens
def process_numbers(numbers):
    total = sum(numbers)
    count = len(numbers)
    evens = [x for x in numbers if x % 2 == 0]
    return total, count, evens

# Sample list of numbers
numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]
total, num_count, even_numbers = process_numbers(numbers)

print(f"Original list: {numbers}")
print(f"Sum: {total}")
print(f"Count: {num_count}")
print(f"Evens: {even_numbers}")

# Save results to a file with a random name
random_suffix = ''.join(random.choices(string.ascii_lowercase + string.digits, k=8))
file_name = f"results_{random_suffix}.txt"
content = f"Original list: {numbers}\nSum: {total}\nCount: {num_count}\nEvens: {even_numbers}"

with open(file_name, 'w') as f:
    f.write(content)

print(f"Results saved to {file_name}")