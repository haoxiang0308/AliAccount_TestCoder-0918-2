import requests
import random
import string

def generate_random_filename():
    """Generates a random filename with a .py extension."""
    random_string = ''.join(random.choices(string.ascii_letters + string.digits, k=10))
    return f"{random_string}.py"

def create_api_script():
    """Creates a Python script that calls a REST API using Requests."""
    script_content = '''import requests

def call_api():
    # Example API call (replace with your desired API)
    url = "https://jsonplaceholder.typicode.com/posts/1"
    response = requests.get(url)

    if response.status_code == 200:
        data = response.json()
        print("API call successful!")
        print(data)
    else:
        print(f"API call failed with status code: {response.status_code}")

if __name__ == "__main__":
    call_api()
'''

    filename = generate_random_filename()
    full_path = f"/workspace/{filename}"
    with open(full_path, 'w') as f:
        f.write(script_content)
    print(f"Python script created: {full_path}")

if __name__ == "__main__":
    create_api_script()
