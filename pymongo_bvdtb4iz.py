import pymongo
import random
import string
from datetime import datetime

# Connect to MongoDB (assuming local installation with default settings)
# If MongoDB is not running locally, change the connection string accordingly
try:
    client = pymongo.MongoClient("mongodb://localhost:27017/", serverSelectionTimeoutMS=5000)
    # Test the connection
    client.admin.command('ismaster')
    print("Connected to MongoDB successfully!")
except Exception as e:
    print(f"Could not connect to MongoDB: {e}")
    exit(1)

# Create a database
db = client["sample_database"]

# Create a collection
collection = db["sample_collection"]

# Generate a random document to insert
random_document = {
    "name": f"Random Document {random.randint(1, 1000)}",
    "value": random.randint(1, 100),
    "description": "This is a randomly generated document for testing PyMongo insert functionality",
    "timestamp": datetime.now(),
    "random_id": ''.join(random.choices(string.ascii_letters + string.digits, k=12)),
    "category": random.choice(["A", "B", "C", "D"]),
    "active": random.choice([True, False])
}

# Insert the document into the collection
result = collection.insert_one(random_document)

print(f"Document inserted successfully with ID: {result.inserted_id}")
print(f"Inserted document details:")
for key, value in random_document.items():
    print(f"  {key}: {value}")

# Retrieve and display the inserted document to confirm
retrieved_doc = collection.find_one({"_id": result.inserted_id})
print(f"\nRetrieved document from database:")
print(f"  ID: {retrieved_doc['_id']}")
print(f"  Name: {retrieved_doc['name']}")
print(f"  Value: {retrieved_doc['value']}")

# Close the connection
client.close()
print("\nConnection closed.")