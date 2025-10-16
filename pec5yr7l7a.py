import pymongo
import random
import string
from datetime import datetime

def generate_random_filename():
    """Generate a random Python filename."""
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_string}.py"

def insert_document():
    """
    Connect to MongoDB and insert a sample document.
    Note: This example assumes a local MongoDB instance.
    For a real application, you would connect to your MongoDB instance.
    """
    try:
        # For this example, we'll demonstrate the code without actually connecting
        # since we might not have a MongoDB instance running
        print("This script demonstrates how to insert a document using PyMongo.")
        print("In a real environment, you would connect to MongoDB like this:")
        print("# client = pymongo.MongoClient('mongodb://localhost:27017/')")
        print("# db = client['your_database_name']")
        print("# collection = db['your_collection_name']")
        
        # Sample document to insert
        sample_document = {
            "name": "John Doe",
            "email": "john.doe@example.com",
            "age": 30,
            "registration_date": datetime.now(),
            "active": True
        }
        
        print(f"Sample document to insert: {sample_document}")
        
        # In a real scenario, you would insert the document like this:
        # result = collection.insert_one(sample_document)
        # print(f"Document inserted with ID: {result.inserted_id}")
        
        # Generate and save this script to a randomly named file
        random_filename = generate_random_filename()
        
        # Save this script to the randomly named file
        with open(__file__, 'r') as original_file:
            script_content = original_file.read()
        
        with open(f"/workspace/{random_filename}", 'w') as new_file:
            new_file.write(script_content)
        
        print(f"This script has been saved to a randomly named file: {random_filename}")
        
    except Exception as e:
        print(f"An error occurred: {e}")

if __name__ == "__main__":
    insert_document()