import requests
import random
import string

def generate_random_string(length=8):
    """Generate a random string of fixed length."""
    letters = string.ascii_lowercase
    return ''.join(random.choice(letters) for i in range(length))

def call_rest_api(url):
    """Call a REST API and return the response."""
    try:
        response = requests.get(url)
        response.raise_for_status()  # Raises an HTTPError for bad responses
        return response.json()
    except requests.exceptions.RequestException as e:
        print(f"An error occurred: {e}")
        return None

def main():
    # Example API endpoint (JSONPlaceholder is a free testing API)
    api_url = "https://jsonplaceholder.typicode.com/posts/1"
    
    print("Calling REST API...")
    data = call_rest_api(api_url)
    
    if data:
        random_filename = generate_random_string()
        filename = f"{random_filename}.py"
        
        # Create a Python script that prints the API data
        script_content = f"""# Generated API response script
api_data = {data}

def display_data():
    print("API Response Data:")
    for key, value in api_data.items():
        print(f"{{key}}: {{value}}")

if __name__ == "__main__":
    display_data()
"""
        
        with open(filename, 'w') as f:
            f.write(script_content)
        
        print(f"Script saved to {filename}")
    else:
        print("Failed to retrieve data from API")

if __name__ == "__main__":
    main()