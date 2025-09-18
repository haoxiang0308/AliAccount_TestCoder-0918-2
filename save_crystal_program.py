import random
import string
import os

# Generate a random filename with .cr extension
random_filename = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + '.cr'
print(f"Random filename: {random_filename}")

# Our Crystal program content
crystal_program = '''# This program outputs the current time in Crystal
puts Time.local
'''

# Write the Crystal program to the random file
with open(random_filename, 'w') as f:
    f.write(crystal_program)

print(f"Crystal program saved to {random_filename}")

# Show the content of the file
print(f"Content of {random_filename}:")
with open(random_filename, 'r') as f:
    print(f.read())