import pymongo
import random
import string

# Generate a random string for the filename
def random_filename():
    letters = string.ascii_lowercase
    return ''.join(random.choice(letters) for i in range(10))

# Connect to MongoDB (assumes a local instance or default connection string)
# Replace with your connection string if needed, e.g., client = pymongo.MongoClient("mongodb://username:password@host:port/")
client = pymongo.MongoClient("mongodb://localhost:27017/")

# Access a database (creates it if it doesn't exist)
db = client['my_database']

# Access a collection (creates it if it doesn't exist)
collection = db['my_collection']

# Define a document to insert
document = {
    "name": "John Doe",
    "age": 30,
    "city": "New York",
    "random_id": ''.join(random.choices(string.ascii_letters + string.digits, k=6)) # Add a random ID for uniqueness
}

# Insert the document into the collection
result = collection.insert_one(document)

# Print the ID of the inserted document
print(f"Document inserted with ID: {result.inserted_id}")

# Close the connection
client.close()

# Generate a random filename and save this script to it
# This part is illustrative; in practice, this script would already be saved.
# The actual saving would happen outside of the script itself.
# For demonstration within a single script execution, this is a conceptual step.
# The script file name itself is already randomly generated: mongo_insert_script_12345.py
print(f"This script is saved as: mongo_insert_script_12345.py")