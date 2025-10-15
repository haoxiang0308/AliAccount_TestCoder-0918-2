import requests
import random
import string

# Example API endpoint (JSONPlaceholder for testing)
api_url = "https://jsonplaceholder.typicode.com/posts/1"

try:
    # Make the API call
    response = requests.get(api_url)
    response.raise_for_status()  # Raise an exception for bad status codes

    # Generate a random filename
    random_filename = "api_data_" + ''.join(random.choices(string.ascii_lowercase + string.digits, k=8)) + ".json"

    # Save the response content to the randomly named file
    with open(random_filename, 'w', encoding='utf-8') as f:
        f.write(response.text)

    print(f"API data saved to {random_filename}")

except requests.exceptions.RequestException as e:
    print(f"An error occurred while calling the API: {e}")
except IOError as e:
    print(f"An error occurred while writing the file: {e}")
