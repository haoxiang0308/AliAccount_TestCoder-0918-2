from selenium import webdriver
from selenium.webdriver.common.by import By
import time

driver = webdriver.Chrome()
try:
    driver.get("https://www.google.com")
    print("Page title is:", driver.title)
    time.sleep(5)  # Let the user actually see something!
finally:
    driver.quit()

