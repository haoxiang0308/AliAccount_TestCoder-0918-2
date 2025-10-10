import requests
import json
import os
import uuid

def call_api_and_save(url, output_dir="./api_responses"):
    """
    Calls a REST API, prints the response, and saves it to a JSON file with a random name.
    """
    # Ensure the output directory exists
    os.makedirs(output_dir, exist_ok=True)

    try:
        print(f"Making GET request to: {url}")
        response = requests.get(url)
        response.raise_for_status()  # Raises an HTTPError for bad responses (4xx or 5xx)

        # Print the status code and JSON response
        print(f"Status Code: {response.status_code}")
        data = response.json()
        print("Response Data:")
        print(json.dumps(data, indent=2))

        # Generate a random filename using uuid
        random_filename = f"api_response_{uuid.uuid4().hex}.json"
        filepath = os.path.join(output_dir, random_filename)

        # Write the JSON response to the file
        with open(filepath, 'w', encoding='utf-8') as f:
            json.dump(data, f, indent=2)

        print(f"\nResponse saved to: {filepath}")

    except requests.exceptions.RequestException as e:
        print(f"An error occurred while making the request: {e}")
    except json.JSONDecodeError:
        print("The response is not valid JSON.")
    except Exception as e:
        print(f"An unexpected error occurred: {e}")

if __name__ == "__main__":
    # Example API endpoint that returns JSON data
    api_url = "https://jsonplaceholder.typicode.com/posts/1"
    call_api_and_save(api_url)