import pymongo
import random
import string

# Generate a random filename
random_filename = 'mongo_insert_' + ''.join(random.choices(string.ascii_lowercase + string.digits, k=6)) + '.py'

# Sample Python script content using PyMongo
script_content = '''
import pymongo

# Connect to the local MongoDB instance (default: localhost:27017)
client = pymongo.MongoClient("mongodb://localhost:27017/")

# Access a database (it will be created if it doesn't exist)
db = client["my_test_database"]

# Access a collection (it will be created if it doesn't exist)
collection = db["my_test_collection"]

# Define a document to insert
document_to_insert = {
    "name": "John Doe",
    "age": 30,
    "city": "New York",
    "random_id": "''' + ''.join(random.choices(string.ascii_letters + string.digits, k=8)) + '''"
}

# Insert the document into the collection
result = collection.insert_one(document_to_insert)

print(f"Document inserted with ID: {result.inserted_id}")

# Close the connection
client.close()
'''

# Write the script content to the randomly named file
with open(random_filename, 'w') as file:
    file.write(script_content)

print(f"PyMongo insertion script created: {random_filename}")
