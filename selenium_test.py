from selenium import webdriver
from selenium.webdriver.common.by import By
import time
import random
import string

# Generate a random filename
random_filename = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + '.py'

# Initialize the web driver (this example uses Firefox)
driver = webdriver.Firefox()

try:
    # Open Google
    driver.get("https://www.google.com")

    # Wait a little for the page to load
    time.sleep(2)

    # Example interaction: Find the search box
    search_box = driver.find_element(By.NAME, "q")
    print(f"Found search box on {driver.current_url}")

    # You can add more interactions here if needed

finally:
    # Close the browser
    driver.quit()

print(f"Selenium test completed. File saved as {random_filename}.")