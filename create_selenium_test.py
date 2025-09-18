import random
import string
import os

# Generate a random filename
def generate_random_filename():
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"selenium_test_{random_string}.py"

# Selenium test code
selenium_test_code = '''from selenium import webdriver
from selenium.webdriver.common.by import By
import time

# Initialize the Chrome driver
driver = webdriver.Chrome()

try:
    # Open Google
    driver.get("https://www.google.com")
    
    # Wait for page to load
    time.sleep(3)
    
    # Verify we're on Google by checking the title
    assert "Google" in driver.title
    print("Successfully opened Google!")
    
finally:
    # Close the browser
    driver.quit()
'''

# Generate random filename
filename = generate_random_filename()
filepath = os.path.join("/workspace", filename)

# Write the test code to the file
with open(filepath, 'w') as f:
    f.write(selenium_test_code)

print(f"Created Selenium test file: {filename}")