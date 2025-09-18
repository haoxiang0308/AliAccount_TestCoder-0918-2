import requests
import json
import uuid

def call_rest_api():
    # Using a public REST API for demonstration
    url = "https://jsonplaceholder.typicode.com/posts/1"
    
    try:
        # Make a GET request to the API
        response = requests.get(url)
        
        # Check if the request was successful
        if response.status_code == 200:
            # Parse the JSON response
            data = response.json()
            
            # Print the data
            print("API Response:")
            print(json.dumps(data, indent=2))
            
            # Save the response to a file
            filename = f"api_response_{uuid.uuid4().hex[:8]}.json"
            with open(filename, 'w') as f:
                json.dump(data, f, indent=2)
            
            print(f"\\nResponse saved to {filename}")
        else:
            print(f"Error: Received status code {response.status_code}")
            
    except requests.exceptions.RequestException as e:
        print(f"Error making request: {e}")

if __name__ == "__main__":
    call_rest_api()