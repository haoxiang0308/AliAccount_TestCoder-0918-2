from flask import Flask, jsonify

app = Flask(__name__)

@app.route('/api/data', methods=['GET'])
def get_data():
    sample_data = {
        "message": "Hello, this is your JSON data!",
        "status": "success",
        "data": {
            "item_id": 12345,
            "name": "Sample Item",
            "available": True
        }
    }
    return jsonify(sample_data)

if __name__ == '__main__':
    app.run(debug=True)