from selenium import webdriver
from selenium.webdriver.common.by import By
from selenium.webdriver.chrome.service import Service
import time
import random
import string

# Create the Selenium test code
selenium_code = '''
from selenium import webdriver
from selenium.webdriver.common.by import By
import time

def test_open_google():
    # Initialize the Chrome driver
    driver = webdriver.Chrome()
    
    try:
        # Open Google
        driver.get("https://www.google.com")
        
        # Wait a bit to see the page
        time.sleep(3)
        
        # Verify that the page title contains "Google"
        assert "Google" in driver.title
        
        print("Test passed: Google page opened successfully!")
        
    finally:
        # Close the browser
        driver.quit()

if __name__ == "__main__":
    test_open_google()
'''

# Generate a random filename
random_filename = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + '.py'

# Write the code to the randomly named file
with open(random_filename, 'w') as f:
    f.write(selenium_code)

print(f"Selenium test saved to: {random_filename}")