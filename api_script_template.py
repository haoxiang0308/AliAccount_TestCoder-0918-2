import requests
import json
import os
import random
import string

def random_filename(ext='.py', length=8):
    """Generate a random filename with a given extension."""
    letters = string.ascii_lowercase + string.digits
    random_part = ''.join(random.choice(letters) for _ in range(length))
    return f"{random_part}{ext}"

def fetch_and_save_api_data(url, output_dir="."):
    """Fetch data from a REST API and save it to a randomly named Python file."""
    try:
        response = requests.get(url)
        response.raise_for_status()  # Raise an exception for bad status codes

        # Generate a random filename
        filename = random_filename()
        filepath = os.path.join(output_dir, filename)

        # Prepare the content for the new file
        content = f'''# Fetched from: {url}
# At: {response.headers.get("Date", "N/A")}
# Status Code: {response.status_code}

api_response_data = {json.dumps(response.json(), indent=2)}
'''
        # Write the content to the new file
        with open(filepath, 'w', encoding='utf-8') as f:
            f.write(content)

        print(f"API data successfully fetched and saved to {filepath}")
        return filepath

    except requests.exceptions.HTTPError as http_err:
        print(f"HTTP error occurred: {http_err}")
    except requests.exceptions.ConnectionError as conn_err:
        print(f"Connection error occurred: {conn_err}")
    except requests.exceptions.Timeout as timeout_err:
        print(f"Timeout error occurred: {timeout_err}")
    except requests.exceptions.RequestException as req_err:
        print(f"An error occurred while fetching the API: {req_err}")
    except json.JSONDecodeError as json_err:
        print(f"Error decoding JSON response: {json_err}")
    except Exception as err:
        print(f"An unexpected error occurred: {err}")

    return None

if __name__ == "__main__":
    # Example API URL
    api_url = "https://jsonplaceholder.typicode.com/posts/1"
    saved_file = fetch_and_save_api_data(api_url)
    if saved_file:
        print(f"Data saved to: {saved_file}")
    else:
        print("Failed to save API data.")