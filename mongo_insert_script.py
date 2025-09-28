import pymongo
from pymongo import MongoClient
import random
import string

# Generate a random filename for the script
def generate_random_filename():
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

# Connect to MongoDB (assumes a local instance or default settings)
client = MongoClient('mongodb://localhost:27017/')

# Access a database (creates it if it doesn't exist)
db = client['my_database']

# Access a collection (creates it if it doesn't exist)
collection = db['my_collection']

# Define the document to insert
document_to_insert = {
    "name": "John Doe",
    "age": 30,
    "city": "New York",
    "random_id": ''.join(random.choices(string.ascii_lowercase + string.digits, k=8))
}

# Insert the document into the collection
insert_result = collection.insert_one(document_to_insert)

print(f"Document inserted with ID: {insert_result.inserted_id}")

# Create the Python script file with PyMongo code
script_content = '''import pymongo
from pymongo import MongoClient

# Connect to MongoDB
client = MongoClient('mongodb://localhost:27017/')

# Access database and collection
db = client['my_database']
collection = db['my_collection']

# Document to insert
document = {
    "name": "Jane Smith",
    "age": 25,
    "city": "San Francisco"
}

# Insert the document
result = collection.insert_one(document)
print(f"Inserted document ID: {result.inserted_id}")
'''

# Write the script content to the randomly generated filename
random_filename = generate_random_filename()
with open(random_filename, 'w') as script_file:
    script_file.write(script_content)

print(f"PyMongo script saved to: {random_filename}")

# Close the MongoDB connection
client.close()
