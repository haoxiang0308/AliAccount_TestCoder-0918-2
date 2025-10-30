import pymongo
import random
import string

# Connect to MongoDB (assuming local MongoDB instance)
try:
    client = pymongo.MongoClient("mongodb://localhost:27017/")
    
    # Create/access database
    db = client["sample_database"]
    
    # Create/access collection
    collection = db["sample_collection"]
    
    # Document to insert
    sample_document = {
        "name": "John Doe",
        "age": 30,
        "email": "john.doe@example.com",
        "timestamp": "2023-01-01T00:00:00Z",
        "random_data": {
            "value": random.randint(1, 100),
            "description": "This is a sample document"
        }
    }
    
    # Insert the document
    result = collection.insert_one(sample_document)
    
    print(f"Document inserted with ID: {result.inserted_id}")
    
except pymongo.errors.ConnectionFailure:
    print("Could not connect to MongoDB. Please ensure MongoDB is running.")
except Exception as e:
    print(f"An error occurred: {e}")
