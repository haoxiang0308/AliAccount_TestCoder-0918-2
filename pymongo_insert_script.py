import pymongo
import random
import string
from datetime import datetime

def generate_random_filename():
    """Generate a random .py filename."""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def insert_document_example():
    """Example function to insert a document using PyMongo."""
    try:
        # Connect to MongoDB (assumes MongoDB is running locally on default port 27017)
        client = pymongo.MongoClient("mongodb://localhost:27017/")
        
        # Create/access a database
        db = client["sample_database"]
        
        # Create/access a collection
        collection = db["sample_collection"]
        
        # Create a sample document to insert
        document = {
            "name": "John Doe",
            "email": "john.doe@example.com",
            "age": 30,
            "registration_date": datetime.now(),
            "status": "active"
        }
        
        # Insert the document
        result = collection.insert_one(document)
        
        print(f"Document inserted with ID: {result.inserted_id}")
        
        # Close the connection
        client.close()
        
        return result.inserted_id
        
    except pymongo.errors.ConnectionFailure:
        print("Could not connect to MongoDB. Please ensure MongoDB is running.")
        return None
    except Exception as e:
        print(f"An error occurred: {e}")
        return None

def create_random_script():
    """Create the PyMongo insert script with a random filename."""
    script_content = '''import pymongo
from datetime import datetime

# Connect to MongoDB
client = pymongo.MongoClient("mongodb://localhost:27017/")

# Create/access a database
db = client["sample_database"]
collection = db["sample_collection"]

# Create and insert a document
document = {
    "name": "Jane Smith",
    "email": "jane.smith@example.com",
    "age": 28,
    "registration_date": datetime.now(),
    "status": "active",
    "created_at": datetime.now()
}

result = collection.insert_one(document)
print(f"Document inserted with ID: {result.inserted_id}")

# Close connection
client.close()
'''
    
    # Generate a random filename
    random_filename = generate_random_filename()
    
    # Write the script to the randomly named file
    with open(random_filename, 'w') as file:
        file.write(script_content)
    
    print(f"PyMongo insert script saved to: {random_filename}")
    return random_filename

if __name__ == "__main__":
    # First, insert a document using the example function
    inserted_id = insert_document_example()
    
    # Then create the random script file
    random_script_name = create_random_script()
    
    print(f"Process completed. Document inserted with ID: {inserted_id}, Script saved as: {random_script_name}")