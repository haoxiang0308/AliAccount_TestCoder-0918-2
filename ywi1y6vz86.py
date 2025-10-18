import random
import string
from selenium import webdriver
from selenium.webdriver.chrome.options import Options
import time

def run_google_test():
    # Set up Chrome options (headless mode for server environments)
    chrome_options = Options()
    chrome_options.add_argument("--headless")  # Run in background
    chrome_options.add_argument("--no-sandbox")  # Bypass OS security model
    chrome_options.add_argument("--disable-dev-shm-usage")  # Overcome limited resource problems
    chrome_options.add_argument("--disable-gpu")  # Applicable to Windows OS only
    chrome_options.add_argument("--remote-debugging-port=9222")  # This is important

    # Initialize the driver
    driver = webdriver.Chrome(options=chrome_options)

    try:
        # Open Google
        driver.get("https://www.google.com")
        
        # Wait for page to load
        time.sleep(2)
        
        # Verify we're on the Google page
        assert "Google" in driver.title
        print("Successfully opened Google!")
        
        # You can add more interactions here if needed
        # For example, finding the search box:
        # search_box = driver.find_element("name", "q")
        
    finally:
        # Close the browser
        driver.quit()

if __name__ == "__main__":
    run_google_test()