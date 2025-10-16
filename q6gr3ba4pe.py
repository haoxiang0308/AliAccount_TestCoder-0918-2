import pymongo
from datetime import datetime

# Connect to MongoDB
client = pymongo.MongoClient("mongodb://localhost:27017/")

# Connect to database and collection
db = client["sample_database"]
collection = db["sample_collection"]

# Create a sample document
document = {
    "name": "Jane Smith",
    "email": "jane.smith@example.com",
    "age": 25,
    "city": "San Francisco",
    "timestamp": datetime.utcnow()
}

# Insert the document
result = collection.insert_one(document)
print(f"Document inserted with ID: {result.inserted_id}")
