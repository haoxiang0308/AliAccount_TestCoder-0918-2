import random
import string
from pymongo import MongoClient
from pymongo.errors import ConnectionFailure

def generate_random_string(length=10):
    """Generate a random string of specified length"""
    letters = string.ascii_lowercase
    return ''.join(random.choice(letters) for i in range(length))

def insert_document():
    """Insert a sample document into MongoDB"""
    try:
        # Connect to MongoDB (assuming it's running locally)
        client = MongoClient('mongodb://localhost:27017/', serverSelectionTimeoutMS=2000)
        
        # Test the connection
        client.admin.command('ping')
        
        # Access database and collection
        db = client['test_database']
        collection = db['test_collection']
        
        # Create a sample document
        document = {
            "name": "John Doe",
            "email": "john.doe@example.com",
            "age": 30,
            "random_id": generate_random_string(8)
        }
        
        # Insert the document
        result = collection.insert_one(document)
        
        print(f"Document inserted with ID: {result.inserted_id}")
        print(f"Document content: {document}")
        
        # Close the connection
        client.close()
        
        return result.inserted_id
        
    except ConnectionFailure:
        print("Could not connect to MongoDB. Please ensure MongoDB is running.")
        print("However, here's the document that would have been inserted:")
        document = {
            "name": "John Doe",
            "email": "john.doe@example.com",
            "age": 30,
            "random_id": generate_random_string(8)
        }
        print(document)
        return None

if __name__ == "__main__":
    insert_document()