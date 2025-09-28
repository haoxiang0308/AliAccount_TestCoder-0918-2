import random
from pymongo import MongoClient

# Connect to MongoDB (assumes a local instance running on default port 27017)
client = MongoClient('mongodb://localhost:27017/')

# Access a database (creates it if it doesn't exist)
db = client['my_test_database']

# Access a collection (creates it if it doesn't exist)
collection = db['my_test_collection']

# Create a sample document to insert
document_to_insert = {
    "name": "John Doe",
    "age": 30,
    "city": "New York",
    "random_id": random.randint(1000, 9999)  # Add a random number for uniqueness
}

try:
    # Insert the document into the collection
    result = collection.insert_one(document_to_insert)

    # Print the ID of the inserted document
    print(f"Document inserted with ID: {result.inserted_id}")

    # Optional: Print the document itself
    print(f"Inserted document: {document_to_insert}")

except Exception as e:
    print(f"An error occurred while inserting the document: {e}")

finally:
    # Close the connection
    client.close()
    print("Connection closed.")
