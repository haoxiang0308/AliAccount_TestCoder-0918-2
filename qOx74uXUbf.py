#!/usr/bin/env python3
"""
PyMongo script to insert a document into a MongoDB collection
"""

from pymongo import MongoClient
from datetime import datetime
import os

def insert_document():
    # MongoDB connection (using default localhost:27017)
    # In production, you would use environment variables for connection details
    client = MongoClient('mongodb://localhost:27017/')
    
    # Access database (creates it if it doesn't exist)
    db = client['test_database']
    
    # Access collection (creates it if it doesn't exist)
    collection = db['test_collection']
    
    # Create a sample document
    document = {
        "name": "Sample Document",
        "created_at": datetime.now(),
        "data": {
            "field1": "value1",
            "field2": "value2"
        }
    }
    
    # Insert the document
    result = collection.insert_one(document)
    
    print(f"Document inserted with ID: {result.inserted_id}")
    
    # Verify the insertion by finding the document
    inserted_doc = collection.find_one({"_id": result.inserted_id})
    print(f"Retrieved document: {inserted_doc}")
    
    # Close the connection
    client.close()
    
    return result.inserted_id

if __name__ == "__main__":
    print("Starting MongoDB document insertion...")
    try:
        doc_id = insert_document()
        print("Document insertion completed successfully!")
    except Exception as e:
        print(f"An error occurred: {e}")