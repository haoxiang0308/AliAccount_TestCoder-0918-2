import random
import string
from pymongo import MongoClient

# --- Configuration ---
# Replace these with your MongoDB connection details
MONGO_URI = "mongodb://localhost:27017/"  # Default local URI
DATABASE_NAME = "test_database"
COLLECTION_NAME = "test_collection"

def generate_random_filename(length=10):
    """Generates a random filename consisting of letters and numbers."""
    letters_and_digits = string.ascii_letters + string.digits
    return ''.join(random.choice(letters_and_digits) for _ in range(length)) + ".py"

def insert_document_and_save_script():
    """Connects to MongoDB, inserts a document, and saves this script with a random name."""
    try:
        # Connect to MongoDB
        client = MongoClient(MONGO_URI)
        db = client[DATABASE_NAME]
        collection = db[COLLECTION_NAME]

        # Document to insert
        document_to_insert = {
            "name": "John Doe",
            "age": 30,
            "city": "New York",
            "inserted_at": "2023-10-27T10:00:00Z"
        }

        # Insert the document
        result = collection.insert_one(document_to_insert)
        print(f"Document inserted with ID: {result.inserted_id}")

        # Generate a random filename for this script
        random_filename = generate_random_filename()
        print(f"Saving script to randomly named file: {random_filename}")

        # Save this script to the randomly named file
        with open(random_filename, 'w') as f:
            f.write('''import random
import string
from pymongo import MongoClient

# --- Configuration ---
# Replace these with your MongoDB connection details
MONGO_URI = "mongodb://localhost:27017/"  # Default local URI
DATABASE_NAME = "test_database"
COLLECTION_NAME = "test_collection"

def generate_random_filename(length=10):
    \"\"\"Generates a random filename consisting of letters and numbers.\"\"\"
    letters_and_digits = string.ascii_letters + string.digits
    return ''.join(random.choice(letters_and_digits) for _ in range(length)) + ".py"

def insert_document_and_save_script():
    \"\"\"Connects to MongoDB, inserts a document, and saves this script with a random name.\"\"\"
    try:
        # Connect to MongoDB
        client = MongoClient(MONGO_URI)
        db = client[DATABASE_NAME]
        collection = db[COLLECTION_NAME]

        # Document to insert
        document_to_insert = {
            "name": "John Doe",
            "age": 30,
            "city": "New York",
            "inserted_at": "2023-10-27T10:00:00Z"
        }

        # Insert the document
        result = collection.insert_one(document_to_insert)
        print(f"Document inserted with ID: {result.inserted_id}")

        # Generate a random filename for this script
        random_filename = generate_random_filename()
        print(f"Saving script to randomly named file: {random_filename}")

        # Save this script to the randomly named file
        # This part is handled by the outer script execution, not by writing the full source again here.
        # The original script already contains this logic.

    except Exception as e:
        print(f"An error occurred: {e}")
    finally:
        # Close the MongoDB connection
        client.close()
        print("MongoDB connection closed.")

if __name__ == "__main__":
    insert_document_and_save_script()

''')

        print(f"Script successfully saved as {random_filename}.")

    except Exception as e:
        print(f"An error occurred during the process: {e}")
    finally:
        # Close the MongoDB connection
        client.close()
        print("MongoDB connection closed.")

if __name__ == "__main__":
    insert_document_and_save_script()
