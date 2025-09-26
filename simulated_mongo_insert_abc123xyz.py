import random
import string
import json

# Define a document to insert
document = {
    "name": "John Doe",
    "age": 30,
    "city": "New York",
    "random_id": ''.join(random.choices(string.ascii_letters + string.digits, k=8))
}

# Print the document that would be inserted
print("Simulated MongoDB Insertion Script:")
print(json.dumps(document, indent=2))
