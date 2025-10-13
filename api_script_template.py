import requests
import json
import os

def call_api_and_save(url, output_filename):
  """
  Calls a REST API, checks for success, and saves the JSON response to a file.

  Args:
    url: The URL of the REST API endpoint.
    output_filename: The name of the file to save the response to.
  """
  try:
    response = requests.get(url)
    response.raise_for_status()  # Raise an exception for bad status codes (4xx or 5xx)

    data = response.json()

    with open(output_filename, 'w', encoding='utf-8') as f:
      json.dump(data, f, indent=2)

    print(f"API call successful. Data saved to {output_filename}")

  except requests.exceptions.HTTPError as http_err:
    print(f"HTTP error occurred: {http_err}")
    print(f"Response content: {response.text}")
  except requests.exceptions.RequestException as req_err:
    print(f"An error occurred during the request: {req_err}")
  except json.JSONDecodeError as json_err:
    print(f"Error decoding JSON response: {json_err}")
  except OSError as os_err:
    print(f"Error saving file: {os_err}")

if __name__ == "__main__":
  # Example API endpoint that returns JSON data
  api_url = "https://jsonplaceholder.typicode.com/posts/1"
  # This script will be used as a template and the output filename will be randomly generated.
  output_file = "PLACEHOLDER_OUTPUT_FILE"
  call_api_and_save(api_url, output_file)
