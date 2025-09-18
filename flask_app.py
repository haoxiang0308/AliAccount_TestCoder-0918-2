from flask import Flask, jsonify
import random
import string

app = Flask(__name__)

@app.route('/api/data')
def get_data():
    # Sample JSON data
    data = {
        'message': 'Hello, World!',
        'status': 'success',
        'data': {
            'id': random.randint(1, 100),
            'name': 'Sample Data',
            'timestamp': '2023-01-01T00:00:00Z'
        }
    }
    return jsonify(data)

@app.route('/')
def home():
    return '<h1>Flask API Server</h1><p>Visit <a href="/api/data">/api/data</a> for JSON data.</p>'

if __name__ == '__main__':
    app.run(debug=True, host='0.0.0.0', port=5001)