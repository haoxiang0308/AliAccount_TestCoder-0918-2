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
            'id': 12345,
            'name': 'Sample Data',
            'timestamp': '2023-10-05T12:30:00Z'
        }
    }
    return jsonify(data)

@app.route('/api/random')
def get_random_data():
    # Generate some random data
    random_data = {
        'random_string': ''.join(random.choices(string.ascii_letters + string.digits, k=10)),
        'random_number': random.randint(1, 1000),
        'random_float': round(random.uniform(1.0, 100.0), 2)
    }
    return jsonify(random_data)

if __name__ == '__main__':
    app.run(debug=True)