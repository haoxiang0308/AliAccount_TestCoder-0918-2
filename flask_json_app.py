from flask import Flask, jsonify
import random
import string

app = Flask(__name__)

@app.route('/data', methods=['GET'])
def get_json_data():
    """Route that returns JSON data"""
    data = {
        'id': random.randint(1, 1000),
        'name': 'Sample Data',
        'description': 'This is a sample JSON response from Flask',
        'status': 'active',
        'items': [
            {'id': 1, 'value': 'item1'},
            {'id': 2, 'value': 'item2'},
            {'id': 3, 'value': 'item3'}
        ]
    }
    return jsonify(data)

@app.route('/', methods=['GET'])
def home():
    """Home route"""
    return jsonify({'message': 'Welcome to the Flask JSON API!'})

if __name__ == '__main__':
    # Generate a random filename for this file
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + '.py'
    print(f"This Flask app could be saved to: {random_name}")
    app.run(debug=True, host='0.0.0.0', port=5000)