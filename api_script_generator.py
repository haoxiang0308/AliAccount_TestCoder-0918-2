import os
import uuid
import requests

def generate_api_script():
    """Generates a Python script that calls a REST API using requests."""
    # Example API: JSONPlaceholder for demonstration
    api_url = "https://jsonplaceholder.typicode.com/posts/1"
    
    script_content = f'''import requests

def main():
    url = "{api_url}"
    response = requests.get(url)
    
    if response.status_code == 200:
        data = response.json()
        print("API call successful!")
        print("Data received:")
        print(data)
    else:
        print(f"Failed to fetch data. Status code: {{response.status_code}}")

if __name__ == "__main__":
    main()
'''
    
    # Generate a random filename
    random_filename = f"/workspace/rest_api_call_{uuid.uuid4().hex[:8]}.py"
    
    try:
        with open(random_filename, 'w') as file:
            file.write(script_content)
        print(f"Script successfully written to {random_filename}")
        return random_filename
    except IOError as e:
        print(f"Error writing file: {{e}}")
        return None

if __name__ == "__main__":
    generated_file = generate_api_script()
    if generated_file:
        print(f"The new script is located at: {{generated_file}}")