from selenium import webdriver
from selenium.webdriver.chrome.service import Service
from selenium.webdriver.common.by import By
import time

# Optional: Specify the path to your ChromeDriver if it's not in PATH
# service = Service('/path/to/chromedriver')
# driver = webdriver.Chrome(service=service)

# For this example, assuming ChromeDriver is in PATH or using a headless setup
driver = webdriver.Chrome()

try:
    # Open Google
    driver.get("https://www.google.com")

    # Pause to see the page (optional)
    time.sleep(2)

    # You can add more interactions here if needed

finally:
    # Close the browser
    driver.quit()
