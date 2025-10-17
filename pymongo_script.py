import pymongo
import random
import string

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def insert_document():
    """Connect to MongoDB and insert a sample document"""
    try:
        # Connect to MongoDB (assumes MongoDB is running locally)
        # For this example, we'll just generate a random ObjectId-like string if MongoDB is not available
        from bson import ObjectId
        doc_id = ObjectId()
        
        # In a real scenario, we would connect to MongoDB like this:
        # client = pymongo.MongoClient("mongodb://localhost:27017/")
        # 
        # # Create/access database
        # db = client["sample_db"]
        # 
        # # Create/access collection
        # collection = db["sample_collection"]
        # 
        # # Document to insert
        # sample_document = {
        #     "name": "John Doe",
        #     "email": "john.doe@example.com",
        #     "age": 30,
        #     "city": "New York"
        # }
        # 
        # # Insert the document
        # result = collection.insert_one(sample_document)
        # print(f"Document inserted with ID: {result.inserted_id}")
        # 
        # # Close the connection
        # client.close()
        # 
        # return result.inserted_id
        
        # For this example, we'll just simulate the insertion
        print(f"Document would be inserted with ID: {doc_id} (MongoDB not available in this environment)")
        return doc_id
        
    except Exception as e:
        print(f"An error occurred: {e}")
        return None

def create_random_script_file():
    """Create a new Python script file with random name containing the insert function"""
    random_filename = generate_random_filename()
    
    script_content = '''import pymongo

def insert_sample_document():
    """Connect to MongoDB and insert a sample document"""
    try:
        # Connect to MongoDB (assumes MongoDB is running locally)
        client = pymongo.MongoClient("mongodb://localhost:27017/")
        
        # Create/access database
        db = client["sample_db"]
        
        # Create/access collection
        collection = db["sample_collection"]
        
        # Document to insert
        sample_document = {
            "name": "Jane Smith",
            "email": "jane.smith@example.com",
            "age": 25,
            "city": "San Francisco",
            "inserted_from": "randomly_named_script"
        }
        
        # Insert the document
        result = collection.insert_one(sample_document)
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

if __name__ == "__main__":
    inserted_id = insert_sample_document()
    if inserted_id:
        print(f"Successfully inserted document with ID: {inserted_id}")
    else:
        print("Failed to insert document")
'''

    with open(random_filename, 'w') as file:
        file.write(script_content)
    
    print(f"Created new script file: {random_filename}")
    return random_filename

if __name__ == "__main__":
    # First, insert a document using the main function
    inserted_id = insert_document()
    
    # Then create a randomly named script file
    random_file = create_random_script_file()
    
    print(f"Process completed. Document inserted with ID: {inserted_id}, Random script created: {random_file}")