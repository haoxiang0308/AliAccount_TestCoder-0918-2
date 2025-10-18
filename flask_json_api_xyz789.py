from flask import Flask, jsonify
import random
import string

app = Flask(__name__)

# Create a route that returns JSON data
@app.route('/api/data')
def get_json_data():
    """A route that returns JSON data"""
    data = {
        "message": "Hello from Flask JSON API!",
        "status": "success",
        "timestamp": "2023-10-19",
        "data": {
            "id": random.randint(1, 1000),
            "name": "Sample JSON Response",
            "values": ["value1", "value2", "value3"],
            "metadata": {
                "version": "1.0",
                "type": "sample-data"
            }
        }
    }
    return jsonify(data)

@app.route('/')
def home():
    """Home route"""
    return "Flask app with JSON route is running!"

if __name__ == '__main__':
    app.run(debug=True)