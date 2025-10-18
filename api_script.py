import requests
import random
import string
import os

def call_rest_api():
    """
    Function to call a REST API using the requests library
    """
    # Example API endpoint (JSONPlaceholder is a free testing API)
    api_url = "https://jsonplaceholder.typicode.com/posts/1"
    
    try:
        # Make the GET request
        response = requests.get(api_url)
        
        # Check if the request was successful
        if response.status_code == 200:
            print("API call successful!")
            print("Response data:", response.json())
            return response.json()
        else:
            print(f"API call failed with status code: {response.status_code}")
            return None
            
    except requests.exceptions.RequestException as e:
        print(f"An error occurred while making the API call: {e}")
        return None

def generate_random_filename():
    """
    Generate a random filename with .py extension
    """
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def save_script_with_random_name():
    """
    Save this script with a randomly generated name
    """
    # Get the current script content
    script_content = '''import requests
import random
import string
import os

def call_rest_api():
    """
    Function to call a REST API using the requests library
    """
    # Example API endpoint (JSONPlaceholder is a free testing API)
    api_url = "https://jsonplaceholder.typicode.com/posts/1"
    
    try:
        # Make the GET request
        response = requests.get(api_url)
        
        # Check if the request was successful
        if response.status_code == 200:
            print("API call successful!")
            print("Response data:", response.json())
            return response.json()
        else:
            print(f"API call failed with status code: {response.status_code}")
            return None
            
    except requests.exceptions.RequestException as e:
        print(f"An error occurred while making the API call: {e}")
        return None

def generate_random_filename():
    """
    Generate a random filename with .py extension
    """
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def save_script_with_random_name():
    """
    Save this script with a randomly generated name
    """
    # Generate random filename
    random_filename = generate_random_filename()
    
    # Write the current script content to the new file
    with open(random_filename, 'w') as f:
        f.write(script_content)
    
    print(f"Script saved with random name: {random_filename}")
    return random_filename

if __name__ == "__main__":
    # Call the API
    api_data = call_rest_api()
    
    # Save this script with a random name
    save_script_with_random_name()
'''
    
    # Generate random filename
    random_filename = generate_random_filename()
    
    # Write the current script content to the new file
    with open(random_filename, 'w') as f:
        f.write(script_content)
    
    print(f"Script saved with random name: {random_filename}")
    return random_filename

if __name__ == "__main__":
    # Call the API
    api_data = call_rest_api()
    
    # Save this script with a random name
    save_script_with_random_name()