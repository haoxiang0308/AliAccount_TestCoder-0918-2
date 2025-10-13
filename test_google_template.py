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
    unittest.main()
