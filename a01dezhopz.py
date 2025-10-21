#!/usr/bin/env python3
"""
Python script using PyMongo to insert a document into MongoDB.
This script connects to a MongoDB instance and inserts a sample document.
"""

from pymongo import MongoClient
import random
import string

# Connect to MongoDB (assumes MongoDB is running locally on default port 27017)
client = MongoClient('mongodb://localhost:27017/')

# Create/access a database
db = client['sample_database']

# Create/access a collection
collection = db['sample_collection']

# Create a sample document to insert
sample_document = {
    'name': 'Sample Document',
    'value': random.randint(1, 100),
    'description': 'This is a randomly generated document inserted using PyMongo',
    'tags': ['python', 'pymongo', 'mongodb', 'insert'],
    'random_id': ''.join(random.choices(string.ascii_letters + string.digits, k=8))
}

# Insert the document into the collection
result = collection.insert_one(sample_document)

print(f"Document inserted with ID: {result.inserted_id}")

# Verify the insertion by finding the document
retrieved_document = collection.find_one({'_id': result.inserted_id})
print(f"Retrieved document: {retrieved_document}")

# Close the connection
client.close()
print("Connection closed.")