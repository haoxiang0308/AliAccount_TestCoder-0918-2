import requests
import random
import string

# Configuration
API_URL = "https://jsonplaceholder.typicode.com/posts/1"  # Example API endpoint
OUTPUT_DIR = "/workspace"

def generate_random_filename(length=8, prefix="api_output_", suffix=".json"):
    """Generates a random filename with a prefix and suffix."""
    random_chars = ''.join(random.choice(string.ascii_lowercase + string.digits) for _ in range(length))
    return f"{prefix}{random_chars}{suffix}"

def fetch_and_save_api_data(url, output_dir):
    """Fetches data from the API and saves it to a randomly named JSON file."""
    try:
        print(f"Fetching data from: {url}")
        response = requests.get(url)
        response.raise_for_status()  # Raise an exception for bad status codes (4xx or 5xx)

        # Generate a random filename
        random_filename = generate_random_filename()
        full_path = f"{output_dir}/{random_filename}"

        # Write the response content to the file
        with open(full_path, 'w', encoding='utf-8') as file:
            file.write(response.text)

        print(f"Data successfully saved to: {full_path}")
        return full_path

    except requests.exceptions.RequestException as e:
        print(f"An error occurred while making the API request: {e}")
        return None
    except IOError as e:
        print(f"An error occurred while writing the file: {e}")
        return None

if __name__ == "__main__":
    saved_file_path = fetch_and_save_api_data(API_URL, OUTPUT_DIR)
    if saved_file_path:
        print(f"The script has completed. Output file: {saved_file_path}")
    else:
        print("The script failed to complete successfully.")