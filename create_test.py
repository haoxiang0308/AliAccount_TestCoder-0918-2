import random
import string
from selenium import webdriver
from selenium.webdriver.chrome.service import Service
from webdriver_manager.chrome import ChromeDriverManager

def generate_random_filename(length=10):
    """Generates a random filename with the given length and a .py extension."""
    letters = string.ascii_lowercase
    return ''.join(random.choice(letters) for i in range(length)) + '.py'

def create_selenium_test_file():
    """Creates a Python file with a basic Selenium test."""
    # The content of the Selenium test
    test_content = '''from selenium import webdriver

def test_open_google():
    driver = webdriver.Chrome()
    try:
        driver.get("https://www.google.com")
        assert "Google" in driver.title
        print("Test passed: Google page loaded successfully.")
    finally:
        driver.quit()

if __name__ == "__main__":
    test_open_google()
'''

    # Generate a random filename
    filename = generate_random_filename()

    # Write the content to the file
    with open(filename, 'w') as f:
        f.write(test_content)

    print(f"Selenium test saved to {filename}")
    return filename

if __name__ == "__main__":
    create_selenium_test_file()
