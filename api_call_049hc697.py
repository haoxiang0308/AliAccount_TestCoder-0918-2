import requests

# Automatically generated script to call a REST API
API_URL = "https://jsonplaceholder.typicode.com/posts/1"

def main():
    try:
        response = requests.get(API_URL)
        response.raise_for_status()  # Raises an HTTPError for bad responses

        print(f"Status Code: {response.status_code}")
        print("Response Headers:", response.headers)
        print("\nResponse Body:")
        print(response.text)

        # Optionally, save the response to a file
        with open("api_response.json", "w", encoding="utf-8") as f:
            f.write(response.text)
        print("\nResponse saved to 'api_response.json'.")

    except requests.exceptions.HTTPError as http_err:
        print(f"HTTP error occurred: {http_err}")
    except requests.exceptions.RequestException as req_err:
        print(f"An error occurred while making the request: {req_err}")
    except Exception as err:
        print(f"An unexpected error occurred: {err}")

if __name__ == "__main__":
    main()
