import random
import string
from pymongo import MongoClient

# --- Configuration ---
MONGO_URI = "mongodb://localhost:27017/"  # Update this if your MongoDB is elsewhere
DATABASE_NAME = "test_db"
COLLECTION_NAME = "test_collection"

def generate_random_filename():
    """Generates a random filename with a .py extension."""
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_string}.py"

def create_and_save_script():
    """Creates the PyMongo insertion script and saves it to a random .py filename."""
    script_content = '''import random
import string
from pymongo import MongoClient

# --- Configuration ---
MONGO_URI = "mongodb://localhost:27017/"  # Update this if your MongoDB is elsewhere
DATABASE_NAME = "test_db"
COLLECTION_NAME = "test_collection"

def generate_random_filename():
    \"\"\"Generates a random filename with a .py extension.\"\"\"
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{{random_string}}.py"

def create_and_save_script():
    \"\"\"Creates the PyMongo insertion script and saves it to a random .py filename.\"\"\"
    script_content = \"\"\"# This is a placeholder for the nested script content\"\"\"
    random_filename = generate_random_filename()
    with open(random_filename, 'w') as f:
        f.write(script_content)
    print(f"Script saved to: {{random_filename}}")

def insert_document():
    \"\"\"Connects to MongoDB and inserts a sample document.\"\"\"
    client = MongoClient(MONGO_URI)
    db = client[DATABASE_NAME]
    collection = db[COLLECTION_NAME]

    # The document to insert
    document_to_insert = {{
        "name": "John Doe",
        "age": 30,
        "city": "New York",
        "random_id": random.randint(1000, 9999)
    }}

    try:
        result = collection.insert_one(document_to_insert)
        print(f"Document inserted with ID: {{result.inserted_id}}")
    except Exception as e:
        print(f"An error occurred: {{e}}")
    finally:
        client.close()

if __name__ == "__main__":
    insert_document()
'''

    random_filename = generate_random_filename()
    with open(random_filename, 'w') as f:
        f.write(script_content)
    print(f"Script saved to: {random_filename}")

def insert_document():
    """Connects to MongoDB and inserts a sample document."""
    client = MongoClient(MONGO_URI)
    db = client[DATABASE_NAME]
    collection = db[COLLECTION_NAME]

    # The document to insert
    document_to_insert = {
        "name": "John Doe",
        "age": 30,
        "city": "New York",
        "random_id": random.randint(1000, 9999)
    }

    try:
        result = collection.insert_one(document_to_insert)
        print(f"Document inserted with ID: {result.inserted_id}")
    except Exception as e:
        print(f"An error occurred: {e}")
    finally:
        client.close()

if __name__ == "__main__":
    insert_document()
