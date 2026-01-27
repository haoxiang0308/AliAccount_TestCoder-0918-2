#!/usr/bin/env python3
"""
Script to insert a document into MongoDB using PyMongo.
"""

from pymongo import MongoClient
import random
import string

def generate_random_string(length=8):
    """Generate a random string of fixed length."""
    letters = string.ascii_lowercase
    return ''.join(random.choice(letters) for i in range(length))

def insert_document():
    """Connect to MongoDB and insert a sample document."""
    try:
        # Connect to MongoDB (default localhost:27017)
        client = MongoClient('mongodb://localhost:27017/')
        
        # Create a database with a random name
        db_name = f"test_db_{generate_random_string()}"
        db = client[db_name]
        
        # Create a collection with a random name
        collection_name = f"test_collection_{generate_random_string()}"
        collection = db[collection_name]
        
        # Sample document to insert
        document = {
            "name": "John Doe",
            "age": 30,
            "email": "john.doe@example.com",
            "city": "New York",
            "random_id": generate_random_string(12)
        }
        
        # Insert the document
        result = collection.insert_one(document)
        
        print(f"Document inserted successfully!")
        print(f"Database: {db_name}")
        print(f"Collection: {collection_name}")
        print(f"Inserted ID: {result.inserted_id}")
        print(f"Document: {document}")
        
        # Verify the insertion
        inserted_doc = collection.find_one({"_id": result.inserted_id})
        print(f"\nVerification - Retrieved document: {inserted_doc}")
        
        # Close the connection
        client.close()
        
    except Exception as e:
        print(f"Error: {e}")

if __name__ == "__main__":
    insert_document()
