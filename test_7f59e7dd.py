from selenium import webdriver
from selenium.webdriver.chrome.service import Service
from webdriver_manager.chrome import ChromeDriverManager

# Selenium test to open Google
service = Service(ChromeDriverManager().install())
driver = webdriver.Chrome(service=service)

try:
    # Open Google
    driver.get("https://www.google.com")
    print("Successfully opened Google")
    
    # Wait a few seconds to see the page
    driver.implicitly_wait(5)
    
finally:
    # Close the browser
    driver.quit()
    print("Browser closed")
