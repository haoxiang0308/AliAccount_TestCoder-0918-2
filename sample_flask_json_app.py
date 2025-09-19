#!/usr/bin/env python3
"""
Flask application with JSON routes
"""

from flask import Flask, jsonify

# Create the Flask application
app = Flask(__name__)

@app.route('/api/data')
def get_data():
    """Return sample JSON data"""
    data = {
        'message': 'Hello, World!',
        'status': 'success',
        'data': {
            'id': 12345,
            'name': 'Sample Data',
            'timestamp': '2023-10-05T12:30:00Z'
        }
    }
    return jsonify(data)

@app.route('/api/status')
def get_status():
    """Return application status as JSON"""
    status = {
        'application': 'Flask JSON API',
        'version': '1.0',
        'status': 'running'
    }
    return jsonify(status)

if __name__ == '__main__':
    # Run the application
    app.run(host='0.0.0.0', port=5000, debug=True)