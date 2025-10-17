import pymongo
from datetime import datetime

# Connect to MongoDB
client = pymongo.MongoClient("mongodb://localhost:27017/")

# Create/access a database
db = client["sample_database"]
collection = db["sample_collection"]

# Create and insert a document
document = {
    "name": "Jane Smith",
    "email": "jane.smith@example.com",
    "age": 28,
    "registration_date": datetime.now(),
    "status": "active",
    "created_at": datetime.now()
}

result = collection.insert_one(document)
print(f"Document inserted with ID: {result.inserted_id}")

# Close connection
client.close()
