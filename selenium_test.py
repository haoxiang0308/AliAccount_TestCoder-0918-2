import random
import string
from selenium import webdriver
from selenium.webdriver.common.by import By
from selenium.webdriver.chrome.options import Options
import time

def create_random_filename():
    """Generate a random filename with .py extension"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def selenium_test():
    # Set up Chrome options (optional, for headless mode)
    chrome_options = Options()
    # chrome_options.add_argument("--headless")  # Uncomment this line if you want to run in headless mode
    
    # Initialize the Chrome driver
    driver = webdriver.Chrome(options=chrome_options)
    
    try:
        # Open Google
        driver.get("https://www.google.com")
        
        # Wait a bit to see the page load
        time.sleep(3)
        
        # Print the title of the page to confirm it loaded
        print(f"Page title: {driver.title}")
        
        # You can add more interactions here if needed
        # For example, find the search box and interact with it
        search_box = driver.find_element(By.NAME, "q")
        search_box.send_keys("Selenium test")
        
        # Wait a bit more
        time.sleep(2)
        
    finally:
        # Close the browser
        driver.quit()

if __name__ == "__main__":
    selenium_test()
    
    # Generate a random filename
    random_filename = create_random_filename()
    print(f"Test completed. Random filename generated: {random_filename}")