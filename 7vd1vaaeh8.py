import pymongo
from pymongo import MongoClient

# Connect to MongoDB
client = MongoClient('mongodb://localhost:27017/')

# Access database and collection
db = client['my_database']
collection = db['my_collection']

# Document to insert
document = {
    "name": "Generated Script Example",
    "type": "auto-generated",
    "value": 100
}

# Insert the document
result = collection.insert_one(document)
print(f"Inserted document ID: {result.inserted_id}")

# Close the connection
client.close()
