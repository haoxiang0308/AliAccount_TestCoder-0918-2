import random
import string
from pymongo import MongoClient

def generate_random_string(length=10):
    """Generate a random string of specified length"""
    letters = string.ascii_lowercase
    return ''.join(random.choice(letters) for _ in range(length))

def insert_document():
    """Insert a sample document into MongoDB"""
    try:
        # Connect to MongoDB (assuming local instance)
        client = MongoClient('mongodb://localhost:27017/', serverSelectionTimeoutMS=2000)
        
        # Access database and collection
        db = client['test_database']
        collection = db['test_collection']
        
        # Create a sample document
        document = {
            "name": "John Doe",
            "email": "john.doe@example.com",
            "age": 30,
            "random_id": generate_random_string()
        }
        
        # Insert the document
        result = collection.insert_one(document)
        print(f"Document inserted with ID: {result.inserted_id}")
        
        # Retrieve and display the inserted document
        inserted_doc = collection.find_one({"_id": result.inserted_id})
        print(f"Retrieved document: {inserted_doc}")
        
        # Close the connection
        client.close()
        
    except Exception as e:
        print(f"Could not connect to MongoDB: {e}")
        print("The script is designed to work with MongoDB, but it's not available in this environment.")
        print("Here's what the document would look like:")
        document = {
            "name": "John Doe",
            "email": "john.doe@example.com",
            "age": 30,
            "random_id": generate_random_string()
        }
        print(document)

if __name__ == "__main__":
    insert_document()