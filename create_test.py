import random
import string
from selenium import webdriver
from selenium.webdriver.chrome.service import Service
from webdriver_manager.chrome import ChromeDriverManager

def generate_random_filename():
    """Generates a random filename with a .py extension."""
    random_string = ''.join(random.choices(string.ascii_letters + string.digits, k=10))
    return f"{random_string}.py"

def create_selenium_test(filename):
    """Creates a Python file with a Selenium test script."""
    test_code = '''from selenium import webdriver
from selenium.webdriver.common.by import By
import time

driver = webdriver.Chrome()
driver.get("https://www.google.com")
time.sleep(5)  # Let the user see the page
driver.quit()
'''
    with open(filename, 'w') as f:
        f.write(test_code)
    print(f"Selenium test script saved to {filename}")

if __name__ == "__main__":
    # Install the ChromeDriver if not present
    service = Service(ChromeDriverManager().install())
    random_filename = generate_random_filename()
    create_selenium_test(random_filename)
