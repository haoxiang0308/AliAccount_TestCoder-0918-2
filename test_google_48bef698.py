from selenium import webdriver
from selenium.webdriver.chrome.service import Service

# Optional: Specify the path to your ChromeDriver if it's not in PATH
# service = Service('/path/to/chromedriver')
# driver = webdriver.Chrome(service=service)

# Initialize the Chrome driver (assuming ChromeDriver is in PATH)
driver = webdriver.Chrome()

try:
    # Open Google
    driver.get("https://www.google.com")

    # Keep the browser open for a few seconds to observe
    import time
    time.sleep(5)

    print("Successfully opened Google and waited 5 seconds.")
finally:
    # Close the browser
    driver.quit()