from flask import Flask, jsonify
import random
import string

app = Flask(__name__)

@app.route('/api/data', methods=['GET'])
def get_json_data():
    """A route that returns JSON data"""
    # Generate some random data to return
    random_id = ''.join(random.choices(string.ascii_letters + string.digits, k=8))
    
    data = {
        'id': random_id,
        'message': 'Hello from Flask!',
        'status': 'success',
        'data': {
            'items': ['item1', 'item2', 'item3'],
            'count': 3,
            'timestamp': '2025-10-30T03:36:00Z'
        }
    }
    return jsonify(data)

@app.route('/', methods=['GET'])
def home():
    """Home route"""
    return jsonify({'message': 'Flask app with JSON route is running!'})

if __name__ == '__main__':
    # Run the Flask app
    app.run(debug=True, host='0.0.0.0', port=5000)