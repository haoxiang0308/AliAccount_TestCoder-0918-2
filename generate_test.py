import random
import string
from selenium import webdriver
from selenium.webdriver.chrome.service import Service
from webdriver_manager.chrome import ChromeDriverManager

def generate_random_filename():
    """Generates a random filename with a .py extension."""
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_string}.py"

def create_selenium_test():
    """Creates the content for the Selenium test."""
    test_content = '''from selenium import webdriver
from selenium.webdriver.common.by import By
import time

driver = webdriver.Chrome()
driver.get("https://www.google.com")
time.sleep(5)  # Let the user see the page
driver.quit()
'''
    return test_content

def save_test_to_file(content, filename):
    """Saves the test content to the specified file."""
    with open(filename, 'w') as f:
        f.write(content)

if __name__ == "__main__":
    filename = generate_random_filename()
    test_content = create_selenium_test()
    save_test_to_file(test_content, filename)
    print(f"Selenium test saved to {filename}")
