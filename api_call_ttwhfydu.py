import requests
import json


def call_api(url):
    """
    Call a REST API using Requests and return the response.
    
    Args:
        url: The API endpoint URL
        
    Returns:
        The JSON response from the API
    """
    try:
        # Make a GET request to the API
        response = requests.get(url)
        
        # Raise an exception for bad status codes
        response.raise_for_status()
        
        # Parse and return the JSON response
        return response.json()
    except requests.exceptions.RequestException as e:
        print(f"Error calling API: {e}")
        return None


def main():
    # Example API endpoint (JSONPlaceholder for testing)
    api_url = "https://jsonplaceholder.typicode.com/posts/1"
    
    # Call the API
    result = call_api(api_url)
    
    if result:
        # Print the response
        print("API Response:")
        print(json.dumps(result, indent=2))
    else:
        print("Failed to retrieve data from API")


if __name__ == "__main__":
    main()
