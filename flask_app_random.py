from flask import Flask, jsonify
import json
import random
import string

app = Flask(__name__)

# Generate a random route name
random_route = '/' + ''.join(random.choices(string.ascii_lowercase + string.digits, k=8))

@app.route(random_route)
def get_json_data():
    """A route that returns JSON data"""
    data = {
        "message": "Hello from Flask!",
        "status": "success",
        "data": {
            "id": 123,
            "name": "Sample Data",
            "items": ["item1", "item2", "item3"]
        }
    }
    return jsonify(data)

@app.route('/')
def home():
    """Home route that tells the user the random route"""
    return f"Visit {random_route} to get JSON data"

if __name__ == '__main__':
    app.run(debug=True)