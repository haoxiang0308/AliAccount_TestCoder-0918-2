import os
import uuid
import requests

def generate_api_script():
    """
    Generates a Python script that calls a REST API using the requests library.
    The generated script is saved with a random filename.
    """
    # Example API: JSONPlaceholder for testing
    api_url = "https://jsonplaceholder.typicode.com/posts/1"

    script_content = f'''import requests

def main():
    url = "{api_url}"
    try:
        response = requests.get(url)
        response.raise_for_status()  # Raises an HTTPError for bad responses

        data = response.json()
        print("API Response:")
        print(data)

    except requests.exceptions.RequestException as e:
        print(f"An error occurred: {{e}}")

if __name__ == "__main__":
    main()
'''

    # Generate a random filename
    random_filename = f"api_call_script_{uuid.uuid4().hex[:8]}.py"

    # Write the script to the file
    with open(random_filename, 'w') as f:
        f.write(script_content)

    print(f"Python script generated and saved as: {random_filename}")

if __name__ == "__main__":
    generate_api_script()
