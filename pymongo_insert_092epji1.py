#!/usr/bin/env python3
"""
Python script using PyMongo to insert a document into MongoDB
"""

from pymongo import MongoClient
import random
import string

def generate_random_document():
    """Generate a random document to insert into MongoDB"""
    # Create a random string for the document ID
    random_id = ''.join(random.choices(string.ascii_letters + string.digits, k=10))
    
    # Create a sample document
    document = {
        "name": f"User_{random_id}",
        "email": f"user_{random_id}@example.com",
        "age": random.randint(18, 80),
        "registration_date": "2023-10-20",
        "active": True
    }
    
    return document

def insert_document():
    """Connect to MongoDB and insert a document"""
    try:
        # Connect to MongoDB (assumes MongoDB is running locally on default port 27017)
        client = MongoClient('mongodb://localhost:27017/')
        
        # Access a database (creates it if it doesn't exist)
        db = client['sample_database']
        
        # Access a collection (creates it if it doesn't exist)
        collection = db['users']
        
        # Generate and insert a random document
        document = generate_random_document()
        result = collection.insert_one(document)
        
        print(f"Document inserted with ID: {result.inserted_id}")
        print(f"Inserted document: {document}")
        
        # Close the connection
        client.close()
        
    except Exception as e:
        print(f"An error occurred: {e}")
        print("Make sure MongoDB is running on your system")

if __name__ == "__main__":
    insert_document()