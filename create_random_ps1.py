import random
import string

def generate_random_filename(ext=".ps1"):
  """Generates a random filename with the given extension."""
  random_string = ''.join(random.choices(string.ascii_letters + string.digits, k=10))
  return f"{random_string}{ext}"

# Generate the random filename
random_filename = generate_random_filename()

# Content for the PowerShell script
ps_script_content = '''# This script outputs the current date and time
Get-Date
'''

# Write the content to the file
with open(random_filename, 'w') as f:
    f.write(ps_script_content)

print(f"Created PowerShell script: {random_filename}")