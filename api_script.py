import requests
import json
import random
import string
import os

def call_rest_api():
    """
    Function to call a REST API and save the response to a randomly named .py file
    """
    # Example API endpoint (JSONPlaceholder is a free testing API)
    api_url = "https://jsonplaceholder.typicode.com/posts/1"
    
    try:
        # Make the API request
        response = requests.get(api_url)
        response.raise_for_status()  # Raise an exception for bad status codes
        
        # Parse the JSON response
        data = response.json()
        
        # Generate a random filename with .py extension
        random_filename = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + '.py'
        
        # Save the API response to the randomly named file
        with open(random_filename, 'w') as file:
            file.write("# API Response Data\n")
            file.write(f"# Retrieved from: {api_url}\n\n")
            file.write("api_data = ")
            file.write(json.dumps(data, indent=2))
        
        print(f"API response saved to: {random_filename}")
        return random_filename
        
    except requests.exceptions.RequestException as e:
        print(f"Error making API request: {e}")
        return None
    except Exception as e:
        print(f"An error occurred: {e}")
        return None

if __name__ == "__main__":
    call_rest_api()