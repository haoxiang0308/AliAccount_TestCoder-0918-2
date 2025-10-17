import uuid
from selenium import webdriver
from selenium.webdriver.chrome.service import Service
from webdriver_manager.chrome import ChromeDriverManager
import os

# Create a Selenium test that opens Google
def create_selenium_test():
    # Set up the Chrome driver
    service = Service(ChromeDriverManager().install())
    driver = webdriver.Chrome(service=service)
    
    try:
        # Open Google
        driver.get("https://www.google.com")
        print("Successfully opened Google")
        
        # Wait a few seconds to see the page
        driver.implicitly_wait(5)
        
    finally:
        # Close the browser
        driver.quit()
        print("Browser closed")

# Generate a random filename
random_filename = f"test_{str(uuid.uuid4())[:8]}.py"

# Create the content for the randomly named file
test_content = '''from selenium import webdriver
from selenium.webdriver.chrome.service import Service
from webdriver_manager.chrome import ChromeDriverManager

# Selenium test to open Google
service = Service(ChromeDriverManager().install())
driver = webdriver.Chrome(service=service)

try:
    # Open Google
    driver.get("https://www.google.com")
    print("Successfully opened Google")
    
    # Wait a few seconds to see the page
    driver.implicitly_wait(5)
    
finally:
    # Close the browser
    driver.quit()
    print("Browser closed")
'''

# Write the test content to the randomly named file
with open(random_filename, 'w') as f:
    f.write(test_content)

print(f"Selenium test saved to: {random_filename}")

# Run the test function
if __name__ == "__main__":
    create_selenium_test()