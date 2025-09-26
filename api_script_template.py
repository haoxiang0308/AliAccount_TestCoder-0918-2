import requests
import random
import string

# Configuration
API_URL = "https://jsonplaceholder.typicode.com/posts/1"  # Example API
OUTPUT_DIR = "/workspace"

def main():
    try:
        # Make the API request
        response = requests.get(API_URL)
        response.raise_for_status()  # Raise an exception for bad status codes

        # Get the data
        data = response.json()

        # Generate a random filename
        random_filename = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + '.py'
        full_path = f"{OUTPUT_DIR}/{random_filename}"

        # Save the data to the randomly named file
        # Here we save the raw JSON response as a string in a Python file
        with open(full_path, 'w') as f:
            f.write(f"# Data from API: {API_URL}\n")
            f.write("data = ")
            f.write(repr(data))
            f.write("\n")
        
        print(f"API data successfully retrieved and saved to {full_path}")

    except requests.exceptions.RequestException as e:
        print(f"An error occurred while fetching the API: {e}")
    except IOError as e:
        print(f"An error occurred while writing the file: {e}")

if __name__ == "__main__":
    main()