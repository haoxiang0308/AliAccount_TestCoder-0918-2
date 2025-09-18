import random
import string
import time
from selenium import webdriver
from selenium.webdriver.chrome.options import Options
from selenium.webdriver.chrome.service import Service
from selenium.webdriver.common.by import By

def generate_random_filename():
    """Generate a random filename with .py extension"""
    letters = string.ascii_lowercase
    random_string = ''.join(random.choice(letters) for i in range(10))
    return f"{random_string}.py"

def create_selenium_test():
    """Create a Selenium test that opens Google"""
    # Configure Chrome options
    chrome_options = Options()
    chrome_options.add_argument("--headless")  # Run in headless mode
    chrome_options.add_argument("--no-sandbox")
    chrome_options.add_argument("--disable-dev-shm-usage")
    
    # Specify the path to chromedriver
    service = Service("/usr/bin/chromedriver")
    
    # Initialize the Chrome driver
    driver = webdriver.Chrome(service=service, options=chrome_options)
    
    try:
        # Open Google
        driver.get("https://www.google.com")
        
        # Wait for page to load
        time.sleep(2)
        
        # Get page title
        title = driver.title
        print(f"Page title: {title}")
        
        # Find the search box
        search_box = driver.find_element(By.NAME, "q")
        if search_box:
            print("Successfully found search box")
        
        # Take a screenshot (optional)
        # driver.save_screenshot("google_screenshot.png")
        # print("Screenshot saved as google_screenshot.png")
        
    except Exception as e:
        print(f"An error occurred: {e}")
    
    finally:
        # Close the browser
        driver.quit()

if __name__ == "__main__":
    print("Running Selenium test to open Google...")
    create_selenium_test()
    print("Test completed.")