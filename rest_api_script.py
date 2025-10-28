import requests
import json
import random
import string
import os

def call_rest_api_and_save():
    """
    Calls a REST API and saves the response to a randomly named .py file
    """
    # Example API - JSONPlaceholder (a free testing API)
    api_url = "https://jsonplaceholder.typicode.com/posts/1"
    
    try:
        # Make the API call
        response = requests.get(api_url)
        response.raise_for_status()  # Raises an HTTPError for bad responses
        
        # Get the API response data
        data = response.json()
        
        # Generate a random filename
        random_filename = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + '.py'
        
        # Create content for the new file
        file_content = f'''# Randomly generated file from API call
# API Response Data:
api_response = {json.dumps(data, indent=2)}

# This file was created by calling: {api_url}

if __name__ == "__main__":
    print("API Response:")
    print(api_response)
'''
        
        # Write the content to the randomly named file
        with open(random_filename, 'w') as file:
            file.write(file_content)
        
        print(f"API call successful!")
        print(f"Response saved to: {random_filename}")
        print(f"API Data: {data}")
        
        return random_filename
        
    except requests.exceptions.RequestException as e:
        print(f"Error making API request: {e}")
        return None
    except Exception as e:
        print(f"An error occurred: {e}")
        return None

if __name__ == "__main__":
    call_rest_api_and_save()