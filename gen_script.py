import sqlite3
import random
import string

# Generate a random Python filename
random_filename = "".join(random.choices(string.ascii_lowercase + string.digits, k=10)) + ".py"

# Content for the Python script
script_content = f"""import sqlite3

# Connect to SQLite database (or create it if it doesn't exist)
conn = sqlite3.connect('example.db')
cursor = conn.cursor()

# Create a table
cursor.execute('''CREATE TABLE IF NOT EXISTS users (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    name TEXT NOT NULL,
    email TEXT UNIQUE NOT NULL,
    age INTEGER
)''')

# Commit the changes and close the connection
conn.commit()
print('Table \\'users\\' created successfully.')
conn.close()
"""

# Write the content to the randomly named file
with open(random_filename, 'w') as f:
    f.write(script_content)

print(f"Generated script: {{random_filename}}")