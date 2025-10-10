from selenium import webdriver

def test_open_google():
    driver = webdriver.Chrome()
    try:
        driver.get("https://www.google.com")
        assert "Google" in driver.title
        print("Test passed: Google page loaded successfully.")
    finally:
        driver.quit()

if __name__ == "__main__":
    test_open_google()
