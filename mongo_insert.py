import pymongo
import random
import string

# Connect to MongoDB (assumes a local instance or adjust connection string)
client = pymongo.MongoClient("mongodb://localhost:27017/")

# Specify the database and collection
db = client["test_database"]
collection = db["test_collection"]

# Generate a random document
random_doc = {
    "name": "John Doe",
    "age": 30,
    "city": "New York",
    "random_id": ''.join(random.choices(string.ascii_letters + string.digits, k=8))
}

# Insert the document into the collection
result = collection.insert_one(random_doc)

# Print the ID of the inserted document
print(f"Document inserted with ID: {result.inserted_id}")

# Close the connection
client.close()
