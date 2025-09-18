import random
import string
from pymongo import MongoClient

def generate_random_string(length=10):
    """Generate a random string of specified length"""
    letters = string.ascii_lowercase
    return ''.join(random.choice(letters) for _ in range(length))

def insert_document():
    """Insert a document into MongoDB"""
    # Connect to MongoDB (assuming it's running locally on default port)
    try:
        client = MongoClient('mongodb://localhost:27017/')
        
        # Access database and collection (they will be created if they don't exist)
        db = client['test_database']
        collection = db['test_collection']
        
        # Create a sample document
        document = {
            "_id": generate_random_string(8),
            "name": "John Doe",
            "email": "john.doe@example.com",
            "age": 30,
            "random_field": generate_random_string(15)
        }
        
        # Insert the document
        result = collection.insert_one(document)
        
        print(f"Document inserted with ID: {result.inserted_id}")
        print(f"Document content: {document}")
        
        # Close the connection
        client.close()
        
    except Exception as e:
        print(f"An error occurred: {e}")

if __name__ == "__main__":
    insert_document()
