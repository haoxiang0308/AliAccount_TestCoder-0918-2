#!/usr/bin/env python3
"""
A Python script that uses Requests to call a REST API and save the response to a file.
"""

import requests
import json
import random
import string
from datetime import datetime

def generate_random_filename():
    """Generate a random filename with .json extension."""
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    timestamp = datetime.now().strftime("%Y%m%d_%H%M%S")
    return f"api_response_{random_string}_{timestamp}.json"

def fetch_and_save_api_data(url):
    """Fetch data from the API and save to a randomly named file."""
    try:
        print(f"Making request to: {url}")
        
        # Make the API request
        response = requests.get(url)
        
        # Raise an exception for bad status codes
        response.raise_for_status()
        
        # Parse the JSON response
        data = response.json()
        
        # Generate a random filename
        filename = generate_random_filename()
        
        # Save the response to the randomly named file
        with open(filename, 'w', encoding='utf-8') as f:
            json.dump(data, f, indent=2)
        
        print(f"API response saved to: {filename}")
        print(f"Response status code: {response.status_code}")
        
        return filename
        
    except requests.exceptions.RequestException as e:
        print(f"Error making request: {e}")
        return None
    except json.JSONDecodeError as e:
        print(f"Error decoding JSON response: {e}")
        return None
    except Exception as e:
        print(f"Unexpected error: {e}")
        return None

if __name__ == "__main__":
    # Using a public API for demonstration
    api_url = "https://jsonplaceholder.typicode.com/posts/1"
    
    saved_file = fetch_and_save_api_data(api_url)
    
    if saved_file:
        print(f"Successfully saved API response to {saved_file}")
    else:
        print("Failed to fetch and save API data")