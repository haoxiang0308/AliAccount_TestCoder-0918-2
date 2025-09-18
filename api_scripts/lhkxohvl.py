#!/usr/bin/env python3
"""
A Python script that demonstrates calling a REST API using the Requests library.
This script fetches data from the JSONPlaceholder API and saves it to a file.
"""

import requests
import json
import random
import string
import sys
import os

def generate_random_filename(extension=".txt"):
    """Generate a random filename with the specified extension."""
    random_chars = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"api_data_{random_chars}{extension}"

def fetch_posts():
    """Fetch posts from the JSONPlaceholder API."""
    url = "https://jsonplaceholder.typicode.com/posts"
    try:
        response = requests.get(url)
        response.raise_for_status()  # Raises an HTTPError for bad responses
        return response.json()
    except requests.exceptions.RequestException as e:
        print(f"Error fetching data: {e}")
        return None

def save_data_to_file(data, filename):
    """Save data to a file in JSON format."""
    try:
        with open(filename, 'w') as f:
            json.dump(data, f, indent=2)
        print(f"Data successfully saved to {filename}")
        return True
    except Exception as e:
        print(f"Error saving data: {e}")
        return False

def main():
    """Main function to orchestrate the API call and data saving."""
    print("Fetching data from JSONPlaceholder API...")
    posts = fetch_posts()
    
    if posts is None:
        print("Failed to fetch data. Exiting.")
        sys.exit(1)
    
    print(f"Successfully fetched {len(posts)} posts.")
    
    # Generate a random filename
    filename = generate_random_filename(".json")
    
    # Save data to the file
    if save_data_to_file(posts, filename):
        print(f"Process completed. File saved as: {filename}")
    else:
        print("Failed to save data to file.")
        sys.exit(1)

if __name__ == "__main__":
    main()