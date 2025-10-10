from selenium import webdriver
from selenium.webdriver.common.by import By
import time

# Initialize the Chrome WebDriver
driver = webdriver.Chrome()

try:
    # Open Google
    driver.get("https://www.google.com")

    # Optional: Wait for a few seconds to see the page load
    time.sleep(5)

    # Example: Find the search box element by its name attribute
    search_box = driver.find_element(By.NAME, "q")

    # Print a confirmation message
    print("Successfully opened Google and found the search box.")

finally:
    # Close the browser window
    driver.quit()
