#!/usr/bin/env python3
"""
A Python script that uses the Requests library to call a REST API
and demonstrates how to work with API responses.
"""

import requests
import json
import random
import string

def call_rest_api():
    """Call a REST API and return the response"""
    # Using JSONPlaceholder as a demo API
    api_url = "https://jsonplaceholder.typicode.com/posts/1"
    
    try:
        response = requests.get(api_url)
        response.raise_for_status()  # Raises an exception for bad status codes
        
        print(f"Status Code: {response.status_code}")
        print(f"Response Headers: {dict(response.headers)}")
        print(f"Response JSON: {json.dumps(response.json(), indent=2)}")
        
        return response.json()
    
    except requests.exceptions.RequestException as e:
        print(f"Error making API request: {e}")
        return None

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

if __name__ == "__main__":
    print("Calling REST API...")
    api_data = call_rest_api()
    
    if api_data:
        # Generate a random filename
        random_filename = generate_random_filename()
        print(f"\nSaving this script to randomly named file: {random_filename}")
        
        # Read the current script content
        with open(__file__, 'r') as f:
            script_content = f.read()
        
        # Write the script content to the randomly named file
        with open(random_filename, 'w') as f:
            f.write(script_content)
        
        print(f"Script successfully saved as {random_filename}")