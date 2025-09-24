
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
    "random_id": "E8aStPrm"
}

# Insert the document into the collection
result = collection.insert_one(document_to_insert)

print(f"Document inserted with ID: {result.inserted_id}")

# Close the connection
client.close()
