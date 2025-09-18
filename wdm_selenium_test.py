import time
from selenium import webdriver
from selenium.webdriver.chrome.options import Options
from selenium.webdriver.common.by import By
from webdriver_manager.chrome import ChromeDriverManager
from selenium.webdriver.chrome.service import Service

def main():
    """Create a Selenium test that opens Google using WebDriver Manager"""
    # Configure Chrome options
    chrome_options = Options()
    chrome_options.add_argument("--headless")  # Run in headless mode
    chrome_options.add_argument("--no-sandbox")
    chrome_options.add_argument("--disable-dev-shm-usage")
    chrome_options.add_argument("--disable-gpu")
    chrome_options.add_argument("--window-size=1920,1080")
    # Specify the path to Chromium binary
    chrome_options.binary_location = "/usr/bin/chromium"
    
    try:
        # Use WebDriver Manager to automatically download and manage ChromeDriver
        service = Service(ChromeDriverManager().install())
        driver = webdriver.Chrome(service=service, options=chrome_options)
        print("Chrome driver initialized successfully")
        
        # Open Google
        driver.get("https://www.google.com")
        print("Opened Google homepage")
        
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
    print("Running Selenium test to open Google with WebDriver Manager...")
    main()