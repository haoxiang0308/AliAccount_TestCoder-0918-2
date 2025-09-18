import random
import string
import time
from selenium import webdriver
from selenium.webdriver.chrome.options import Options
from selenium.webdriver.common.by import By
from selenium.webdriver.chrome.service import Service
from webdriver_manager.chrome import ChromeDriverManager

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
    chrome_options.add_argument("--disable-gpu")
    chrome_options.add_argument("--window-size=1920,1080")
    
    # For systems with Chromium instead of Chrome
    # chrome_options.binary_location = "/usr/bin/chromium"
    
    try:
        # Use WebDriver Manager to automatically download and manage ChromeDriver
        service = Service(ChromeDriverManager().install())
        driver = webdriver.Chrome(service=service, options=chrome_options)
        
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
            
        # Close the browser
        driver.quit()
        print("Test completed successfully")
        
    except Exception as e:
        print(f"An error occurred: {e}")
        # Try to quit the driver if it was initialized
        try:
            driver.quit()
        except:
            pass

if __name__ == "__main__":
    print("Running Selenium test to open Google...")
    create_selenium_test()