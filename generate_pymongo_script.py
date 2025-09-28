import random
import string

# Generate a random filename for the script
def generate_random_filename():
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

# Define the PyMongo script content
pymongo_script_content = '''import pymongo
from pymongo import MongoClient

# Connect to MongoDB
client = MongoClient('mongodb://localhost:27017/')

# Access database and collection
db = client['my_database']
collection = db['my_collection']

# Document to insert
document = {
    "name": "Generated Script Example",
    "type": "auto-generated",
    "value": 100
}

# Insert the document
result = collection.insert_one(document)
print(f"Inserted document ID: {result.inserted_id}")

# Close the connection
client.close()
'''

# Write the script content to the randomly generated filename
random_filename = generate_random_filename()
with open(random_filename, 'w') as script_file:
    script_file.write(pymongo_script_content)

print(f"PyMongo script saved to: {random_filename}")
