import pymongo
import random
import string

# Create a random filename
def generate_random_filename():
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

# Connect to MongoDB (assuming local MongoDB instance)
try:
    client = pymongo.MongoClient("mongodb://localhost:27017/")
    
    # Create/access database
    db = client["sample_database"]
    
    # Create/access collection
    collection = db["sample_collection"]
    
    # Document to insert
    sample_document = {
        "name": "John Doe",
        "age": 30,
        "email": "john.doe@example.com",
        "timestamp": "2023-01-01T00:00:00Z",
        "random_data": {
            "value": random.randint(1, 100),
            "description": "This is a sample document"
        }
    }
    
    # Insert the document
    result = collection.insert_one(sample_document)
    
    print(f"Document inserted with ID: {result.inserted_id}")
    
    # Create a random filename and save this script to it
    random_filename = generate_random_filename()
    
    # Save this script to the randomly named file
    with open(random_filename, 'w') as f:
        f.write('''import pymongo
import random
import string

# Connect to MongoDB (assuming local MongoDB instance)
try:
    client = pymongo.MongoClient("mongodb://localhost:27017/")
    
    # Create/access database
    db = client["sample_database"]
    
    # Create/access collection
    collection = db["sample_collection"]
    
    # Document to insert
    sample_document = {
        "name": "John Doe",
        "age": 30,
        "email": "john.doe@example.com",
        "timestamp": "2023-01-01T00:00:00Z",
        "random_data": {
            "value": random.randint(1, 100),
            "description": "This is a sample document"
        }
    }
    
    # Insert the document
    result = collection.insert_one(sample_document)
    
    print(f"Document inserted with ID: {result.inserted_id}")
    
except pymongo.errors.ConnectionFailure:
    print("Could not connect to MongoDB. Please ensure MongoDB is running.")
except Exception as e:
    print(f"An error occurred: {e}")
''')
    
    print(f"Script saved to randomly named file: {random_filename}")

except pymongo.errors.ConnectionFailure:
    print("Could not connect to MongoDB. Please ensure MongoDB is running.")
except Exception as e:
    print(f"An error occurred: {e}")
finally:
    # Create a random filename and save this script to it regardless of MongoDB connection
    random_filename = generate_random_filename()

    # Save this script to the randomly named file
    with open(random_filename, 'w') as f:
        f.write('''import pymongo
import random
import string

# Connect to MongoDB (assuming local MongoDB instance)
try:
    client = pymongo.MongoClient("mongodb://localhost:27017/")
    
    # Create/access database
    db = client["sample_database"]
    
    # Create/access collection
    collection = db["sample_collection"]
    
    # Document to insert
    sample_document = {
        "name": "John Doe",
        "age": 30,
        "email": "john.doe@example.com",
        "timestamp": "2023-01-01T00:00:00Z",
        "random_data": {
            "value": random.randint(1, 100),
            "description": "This is a sample document"
        }
    }
    
    # Insert the document
    result = collection.insert_one(sample_document)
    
    print(f"Document inserted with ID: {result.inserted_id}")
    
except pymongo.errors.ConnectionFailure:
    print("Could not connect to MongoDB. Please ensure MongoDB is running.")
except Exception as e:
    print(f"An error occurred: {e}")
''')
    
    print(f"Script saved to randomly named file: {random_filename}")