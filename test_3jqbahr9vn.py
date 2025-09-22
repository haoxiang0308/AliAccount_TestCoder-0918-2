from selenium import webdriver
from selenium.webdriver.common.by import By
import time
import random
import string

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_chars = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"test_{random_chars}.py"

def test_google_search():
    """Test to open Google and perform a search"""
    # Initialize the Chrome driver
    driver = webdriver.Chrome()
    
    try:
        # Open Google
        driver.get("https://www.google.com")
        
        # Wait for the page to load
        time.sleep(2)
        
        # Check if we're on Google homepage
        assert "Google" in driver.title
        print("Successfully opened Google homepage")
        
        # Find the search box
        search_box = driver.find_element(By.NAME, "q")
        
        # Enter a search term
        search_box.send_keys("Selenium testing")
        
        # Submit the search
        search_box.submit()
        
        # Wait for results
        time.sleep(3)
        
        # Check if search results are displayed
        assert "Selenium testing" in driver.title
        print("Search results page loaded successfully")
        
    finally:
        # Close the browser
        driver.quit()

if __name__ == "__main__":
    test_google_search()