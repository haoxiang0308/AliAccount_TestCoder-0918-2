import time
import random
import string

def create_random_filename():
    """Generate a random filename with .py extension"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def run_simulated_selenium_test():
    """Simulate a Selenium test that opens Google"""
    print("Simulating: Opening Google with Selenium...")
    
    # Wait for page to load (simulated)
    time.sleep(2)
    
    print("Successfully simulated opening Google")
    
if __name__ == "__main__":
    run_simulated_selenium_test()
