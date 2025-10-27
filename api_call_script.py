#!/usr/bin/env python3
"""
A Python script that uses the Requests library to call a REST API
and demonstrate basic API interaction.
"""

import requests
import json
import random
import string

def generate_random_filename():
    """Generate a random filename with .py extension."""
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_string}.py"

def call_rest_api(url):
    """Make a GET request to the specified URL and return the response."""
    try:
        response = requests.get(url)
        response.raise_for_status()  # Raises an HTTPError for bad responses
        return response.json()
    except requests.exceptions.RequestException as e:
        print(f"Error occurred while making API request: {e}")
        return None

def save_data_to_random_file(data):
    """Save the provided data to a randomly named .py file."""
    random_filename = generate_random_filename()
    
    with open(random_filename, 'w') as file:
        file.write("# Generated file with API response data\n\n")
        file.write("api_response = ")
        file.write(json.dumps(data, indent=2))
        file.write("\n")
    
    print(f"Data saved to {random_filename}")
    return random_filename

def main():
    # Example API endpoint (JSONPlaceholder is a free testing API)
    api_url = "https://jsonplaceholder.typicode.com/posts/1"
    
    print(f"Calling API: {api_url}")
    
    # Call the API
    api_data = call_rest_api(api_url)
    
    if api_data:
        print("API call successful!")
        print(f"Response: {json.dumps(api_data, indent=2)[:200]}...")
        
        # Save the response to a randomly named .py file
        random_file = save_data_to_random_file(api_data)
        print(f"Response saved to {random_file}")
    else:
        print("Failed to get API response")

if __name__ == "__main__":
    main()