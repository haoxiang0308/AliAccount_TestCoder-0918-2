from selenium import webdriver
from selenium.webdriver.common.by import By
import time

def test_open_google():
    # Initialize the Chrome WebDriver
    driver = webdriver.Chrome()
    try:
        # Navigate to Google
        driver.get("https://www.google.com")
        # Pause briefly to see the page load
        time.sleep(2)
        print("Successfully opened Google.")
    finally:
        # Close the browser window
        driver.quit()

if __name__ == "__main__":
    test_open_google()