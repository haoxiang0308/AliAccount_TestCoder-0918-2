import requests
import json
import random
import string

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_chars = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"api_script_{random_chars}.py"

def call_rest_api(url, method="GET", data=None, headers=None):
    """
    Call a REST API endpoint
    
    Args:
        url (str): The API endpoint URL
        method (str): HTTP method (GET, POST, PUT, DELETE)
        data (dict): Data to send with the request
        headers (dict): HTTP headers to include
        
    Returns:
        dict: Response data or error information
    """
    try:
        # Set default headers if none provided
        if headers is None:
            headers = {'Content-Type': 'application/json'}
        
        # Make the appropriate HTTP request based on method
        if method.upper() == "GET":
            response = requests.get(url, headers=headers)
        elif method.upper() == "POST":
            response = requests.post(url, headers=headers, json=data)
        elif method.upper() == "PUT":
            response = requests.put(url, headers=headers, json=data)
        elif method.upper() == "DELETE":
            response = requests.delete(url, headers=headers)
        else:
            return {"error": f"Unsupported HTTP method: {method}"}
        
        # Raise an exception for bad status codes
        response.raise_for_status()
        
        # Try to parse JSON response, fallback to text
        try:
            content = response.json()
        except json.JSONDecodeError:
            content = response.text
            
        return {
            "status_code": response.status_code,
            "headers": dict(response.headers),
            "content": content
        }
        
    except requests.exceptions.RequestException as e:
        return {"error": str(e)}

def main():
    """Main function demonstrating API calls"""
    print("REST API Client using Python Requests")
    print("=" * 40)
    
    # Example 1: GET request to a public API
    print("\n1. Making a GET request to JSONPlaceholder API...")
    url = "https://jsonplaceholder.typicode.com/posts/1"
    result = call_rest_api(url, "GET")
    
    if "error" in result:
        print(f"Error: {result['error']}")
    else:
        print(f"Status Code: {result['status_code']}")
        print("Response:")
        print(json.dumps(result['content'], indent=2))
    
    # Example 2: POST request to a public API
    print("\n2. Making a POST request to JSONPlaceholder API...")
    url = "https://jsonplaceholder.typicode.com/posts"
    post_data = {
        "title": "Python Requests Demo",
        "body": "This is a test post created with Python Requests library",
        "userId": 1
    }
    result = call_rest_api(url, "POST", post_data)
    
    if "error" in result:
        print(f"Error: {result['error']}")
    else:
        print(f"Status Code: {result['status_code']}")
        print("Response:")
        print(json.dumps(result['content'], indent=2))

if __name__ == "__main__":
    main()