"""
Selenium test to open Google
"""

from selenium import webdriver
from selenium.webdriver.common.by import By
from selenium.webdriver.firefox.options import Options
import time

def test_open_google():
    # Set up Firefox options
    options = Options()
    options.add_argument("--headless")  # Run in headless mode
    
    # Initialize the Firefox driver
    driver = webdriver.Firefox(options=options)
    
    try:
        # Open Google
        driver.get("https://www.google.com")
        
        # Wait for page to load
        time.sleep(3)
        
        # Verify we're on Google by checking the title
        assert "Google" in driver.title
        print("Successfully opened Google!")
        
        # Optional: Search for something
        search_box = driver.find_element(By.NAME, "q")
        search_box.send_keys("Selenium test")
        search_box.submit()
        
        # Wait for search results
        time.sleep(3)
        
        # Verify search results page
        assert "Selenium test" in driver.title
        print("Search completed successfully!")
        
    except Exception as e:
        print(f"An error occurred: {e}")
        
    finally:
        # Close the browser
        driver.quit()

if __name__ == "__main__":
    test_open_google()