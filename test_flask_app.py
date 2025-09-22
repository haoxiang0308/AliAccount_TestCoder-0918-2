import sys
import os
# Add the workspace to the Python path
sys.path.append('/workspace')

# Import the Flask app
import flask_app_7d9k2m

# Create a test client
app = flask_app_7d9k2m.app
app.config['TESTING'] = True

# Test the routes
with app.test_client() as client:
    # Test the /api/data route
    response = client.get('/api/data')
    print("Status Code for /api/data:", response.status_code)
    print("Response JSON for /api/data:", response.get_json())
    
    # Test the /api/random route
    response = client.get('/api/random')
    print("\nStatus Code for /api/random:", response.status_code)
    print("Response JSON for /api/random:", response.get_json())