import requests
import json
import random
import string

def generate_random_filename(length=8, prefix="api_output_", suffix=".json"):
    """Generates a random filename."""
    random_string = ''.join(random.choices(string.ascii_letters + string.digits, k=length))
    return f"{prefix}{random_string}{suffix}"

def call_api_and_save(url, output_dir="./"):
    """Calls a REST API and saves the response to a randomly named JSON file."""
    try:
        # Make the API call
        print(f"Making GET request to: {url}")
        response = requests.get(url)

        # Raise an exception for bad status codes
        response.raise_for_status()

        # Parse the JSON response
        data = response.json()
        print("API call successful. Data retrieved.")

        # Generate a random filename
        filename = generate_random_filename()
        filepath = f"{output_dir}/{filename}"

        # Write the data to the file
        with open(filepath, 'w', encoding='utf-8') as f:
            json.dump(data, f, indent=4)

        print(f"Data successfully saved to {filepath}")
        return filepath

    except requests.exceptions.HTTPError as http_err:
        print(f"HTTP error occurred: {http_err}")
    except requests.exceptions.ConnectionError as conn_err:
        print(f"Error connecting to API: {conn_err}")
    except requests.exceptions.Timeout as timeout_err:
        print(f"Timeout error occurred: {timeout_err}")
    except requests.exceptions.RequestException as req_err:
        print(f"An error occurred during the request: {req_err}")
    except json.JSONDecodeError as json_err:
        print(f"Error decoding JSON response: {json_err}")
    except IOError as io_err:
        print(f"Error writing file: {io_err}")
    except Exception as e:
        print(f"An unexpected error occurred: {e}")

    return None

if __name__ == "__main__":
    # Example API endpoint that returns JSON data
    API_URL = "https://jsonplaceholder.typicode.com/posts/1"
    OUTPUT_DIR = "/workspace"

    saved_file = call_api_and_save(API_URL, OUTPUT_DIR)
    if saved_file:
        print(f"Script completed. Output file: {saved_file}")
    else:
        print("Script completed with errors.")