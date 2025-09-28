import pymongo
import random
import string

# Generate a random filename
random_filename = 'mongo_insert_' + ''.join(random.choices(string.ascii_lowercase + string.digits, k=8)) + '.py'

# MongoDB connection details (adjust as needed)
client = pymongo.MongoClient("mongodb://localhost:27017/")  # Replace with your connection string
db = client["test_database"]
collection = db["test_collection"]

# Document to insert
document_to_insert = {
    "name": "John Doe",
    "age": 30,
    "city": "New York"
}

try:
    # Insert the document
    result = collection.insert_one(document_to_insert)
    print(f"Document inserted with ID: {result.inserted_id}")

    # Example of saving this script itself to the random filename
    with open(random_filename, 'w') as f:
        f.write('# Auto-generated script\n')
        f.write('# Inserted document ID: ' + str(result.inserted_id) + '\n')
        f.write('print("Hello from the auto-saved script!")\n')

    print(f"Script saved to {random_filename}")

except pymongo.errors.ConnectionFailure:
    print("Could not connect to MongoDB. Please ensure the MongoDB server is running.")
except Exception as e:
    print(f"An error occurred: {e}")
finally:
    client.close()