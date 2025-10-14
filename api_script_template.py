import requests
import json
import os

def call_api_and_save(url, output_file):
  """
  Calls a REST API, gets the response, and saves it to a file.

  Args:
    url: The URL of the REST API endpoint.
    output_file: The name of the file to save the response data.
  """
  try:
    response = requests.get(url)
    response.raise_for_status()  # Raise an exception for bad status codes

    # Parse the JSON response
    data = response.json()

    # Save the data to the specified file
    with open(output_file, 'w', encoding='utf-8') as f:
      json.dump(data, f, indent=2)

    print(f"API response saved to {output_file}")

  except requests.exceptions.RequestException as e:
    print(f"An error occurred while calling the API: {e}")
  except json.JSONDecodeError:
    print("Error: The response is not valid JSON.")
  except IOError as e:
    print(f"An error occurred while writing the file: {e}")

if __name__ == "__main__":
  # Example API: JSONPlaceholder
  API_URL = "https://jsonplaceholder.typicode.com/posts/1"
  OUTPUT_FILE = "api_response.json"
  call_api_and_save(API_URL, OUTPUT_FILE)
