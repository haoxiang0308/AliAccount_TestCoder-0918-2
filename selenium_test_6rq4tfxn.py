import unittest
from selenium import webdriver
from selenium.webdriver.common.by import By
import random
import string

class TestGoogle(unittest.TestCase):

    def setUp(self):
        self.driver = webdriver.Chrome()

    def test_open_google(self):
        driver = self.driver
        driver.get("https://www.google.com")
        self.assertIn("Google", driver.title)

    def tearDown(self):
        self.driver.quit()

if __name__ == "__main__":
    # Generate a random filename
    random_filename = "selenium_test_" + ''.join(random.choices(string.ascii_lowercase + string.digits, k=8)) + ".py"
    with open(random_filename, 'w') as f:
        f.write(open(__file__).read())
    print(f"Test saved to {random_filename}")
    unittest.main()