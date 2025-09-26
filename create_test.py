import random
import string
from selenium import webdriver
from selenium.webdriver.chrome.service import Service

def generate_random_filename(length=10):
    """Generates a random filename with a .py extension."""
    letters = string.ascii_lowercase
    random_string = ''.join(random.choice(letters) for i in range(length))
    return f"{random_string}.py"

def create_selenium_test():
    """Creates the content for the Selenium test."""
    test_content = '''from selenium import webdriver
from selenium.webdriver.common.by import By
import time

driver = webdriver.Chrome()
try:
    driver.get("https://www.google.com")
    print("Page title is:", driver.title)
    time.sleep(5)  # Let the user actually see something!
finally:
    driver.quit()

'''
    return test_content

if __name__ == "__main__":
    random_filename = generate_random_filename()
    test_code = create_selenium_test()

    with open(random_filename, 'w') as f:
        f.write(test_code)

    print(f"Selenium test saved to {random_filename}")