import requests
import random
import string
import os

def generate_random_filename(length=8, prefix="", suffix=".py"):
    """Generates a random filename."""
    random_string = ''.join(random.choice(string.ascii_lowercase + string.digits) for _ in range(length))
    return f"{prefix}{random_string}{suffix}"

def create_api_script(url, output_filename):
    """Creates a Python script that calls a REST API and saves the response."""
    script_content = f'''import requests

# Automatically generated script to call a REST API
API_URL = "{url}"

def main():
    try:
        response = requests.get(API_URL)
        response.raise_for_status()  # Raises an HTTPError for bad responses

        print(f"Status Code: {{response.status_code}}")
        print("Response Headers:", response.headers)
        print("\\nResponse Body:")
        print(response.text)

        # Optionally, save the response to a file
        with open("api_response.json", "w", encoding="utf-8") as f:
            f.write(response.text)
        print("\\nResponse saved to 'api_response.json'.")

    except requests.exceptions.HTTPError as http_err:
        print(f"HTTP error occurred: {{http_err}}")
    except requests.exceptions.RequestException as req_err:
        print(f"An error occurred while making the request: {{req_err}}")
    except Exception as err:
        print(f"An unexpected error occurred: {{err}}")

if __name__ == "__main__":
    main()
'''
    with open(output_filename, 'w') as f:
        f.write(script_content)
    print(f"Python script generated: {{output_filename}}")

if __name__ == "__main__":
    # Example API URL, replace with your desired API
    api_url = "https://jsonplaceholder.typicode.com/posts/1"
    random_filename = generate_random_filename(prefix="api_call_")
    create_api_script(api_url, random_filename)