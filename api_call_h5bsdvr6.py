import requests
import json

def call_api_and_save(url, output_file):
  """
  Calls a REST API, retrieves JSON data, and saves it to a file.

  Args:
    url: The URL of the REST API endpoint.
    output_file: The name of the file to save the data to.
  """
  try:
    # Make the GET request
    response = requests.get(url)

    # Raise an exception for bad status codes (4xx or 5xx)
    response.raise_for_status()

    # Parse the JSON response
    data = response.json()

    # Save the data to the specified file
    with open(output_file, 'w', encoding='utf-8') as f:
      json.dump(data, f, indent=4, ensure_ascii=False)

    print(f"Successfully retrieved data from {url} and saved to {output_file}")

  except requests.exceptions.HTTPError as http_err:
    print(f"HTTP error occurred: {http_err}")
  except requests.exceptions.RequestException as req_err:
    print(f"An error occurred during the request: {req_err}")
  except json.JSONDecodeError as json_err:
    print(f"Error decoding JSON response: {json_err}")
  except IOError as io_err:
    print(f"Error writing to file: {io_err}")
  except Exception as e:
    print(f"An unexpected error occurred: {e}")


if __name__ == "__main__":
  # Example API endpoint (JSONPlaceholder is a common test API)
  API_URL = "https://jsonplaceholder.typicode.com/posts/1"
  OUTPUT_FILE = "api_output.json" # This will be replaced by the main script

  call_api_and_save(API_URL, OUTPUT_FILE)