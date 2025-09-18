from flask import Flask, jsonify

app = Flask(__name__)

@app.route('/api/data')
def get_data():
    # Sample JSON data
    data = {
        'message': 'Hello, World!',
        'status': 'success',
        'data': {
            'id': 123,
            'name': 'Sample Data',
            'items': ['item1', 'item2', 'item3']
        }
    }
    return jsonify(data)

@app.route('/')
def home():
    return '<h1>Flask API Server</h1><p>Visit <a href="/api/data">/api/data</a> for JSON data</p>'

if __name__ == '__main__':
    app.run(debug=True)