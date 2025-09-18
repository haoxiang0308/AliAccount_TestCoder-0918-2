# Test script for Flask JSON route
import requests
import sys

try:
    response = requests.get('http://localhost:5001/api/data', timeout=5)
    if response.status_code == 200:
        print("SUCCESS: Flask route is returning JSON data")
        print("Response:", response.json())
        sys.exit(0)
    else:
        print(f"ERROR: Received status code {response.status_code}")
        sys.exit(1)
except requests.exceptions.RequestException as e:
    print(f"ERROR: Could not connect to Flask app - {e}")
    sys.exit(1)