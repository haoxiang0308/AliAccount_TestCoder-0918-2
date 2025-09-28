import random
import string
from pymongo import MongoClient

# --- Configuration ---
MONGO_URI = "mongodb://localhost:27017/"  # Adjust if your MongoDB server is elsewhere
DATABASE_NAME = "test_db"
COLLECTION_NAME = "test_collection"

def generate_random_filename(length=10):
    """Generates a random filename with a .py extension."""
    letters = string.ascii_lowercase
    random_part = ''.join(random.choice(letters) for i in range(length))
    return f"{random_part}.py"

def insert_document_and_save_script():
    """Connects to MongoDB, inserts a document, and saves this script with a random name."""
    client = MongoClient(MONGO_URI)
    db = client[DATABASE_NAME]
    collection = db[COLLECTION_NAME]

    # Document to insert
    sample_document = {
        "name": "John Doe",
        "age": 30,
        "city": "New York",
        "random_id": random.randint(1000, 9999)
    }

    # Insert the document
    result = collection.insert_one(sample_document)
    print(f"Document inserted with ID: {result.inserted_id}")

    # Generate a random filename for this script
    random_filename = generate_random_filename()

    # Save this script to the new random filename
    with open(__file__, 'r') as source_file:
        script_content = source_file.read()

    with open(random_filename, 'w') as new_file:
        new_file.write(script_content)

    print(f"This script has been saved to the new file: {random_filename}")

    # Close the connection
    client.close()

if __name__ == "__main__":
    insert_document_and_save_script()
