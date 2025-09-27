import random
import string
from pymongo import MongoClient

# --- Configuration ---
# Replace these with your actual MongoDB connection details
MONGO_URI = "mongodb://localhost:27017/"  # Default local URI
DATABASE_NAME = "test_db"
COLLECTION_NAME = "test_collection"

# --- Script Logic ---
def generate_random_filename(length=10, prefix="mongo_script_", suffix=".py"):
    """Generates a random filename."""
    random_part = ''.join(random.choices(string.ascii_letters + string.digits, k=length))
    return f"{prefix}{random_part}{suffix}"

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

    # Save this script with a random name
    random_filename = generate_random_filename()
    with open(random_filename, 'w') as f:
        f.write('''import random
import string
from pymongo import MongoClient

# --- Configuration ---
# Replace these with your actual MongoDB connection details
MONGO_URI = "mongodb://localhost:27017/"  # Default local URI
DATABASE_NAME = "test_db"
COLLECTION_NAME = "test_collection"

# --- Script Logic ---
def generate_random_filename(length=10, prefix="mongo_script_", suffix=".py"):
    """Generates a random filename."""
    random_part = ''.join(random.choices(string.ascii_letters + string.digits, k=length))
    return f"{prefix}{random_part}{suffix}"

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

    # Save this script with a random name
    random_filename = generate_random_filename()
    with open(random_filename, 'w') as f:
        f.write("<THIS_SCRIPT_CONTENT_WOULD_BE_HERE>")
    print(f"Original script saved as: {random_filename}")

    client.close()

if __name__ == "__main__":
    insert_document_and_save_script()
''')
    print(f"Original script saved as: {random_filename}")

    client.close()

if __name__ == "__main__":
    insert_document_and_save_script()
