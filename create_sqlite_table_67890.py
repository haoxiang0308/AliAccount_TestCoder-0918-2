import sqlite3

# Connect to a new or existing database
conn = sqlite3.connect('example.db')
cursor = conn.cursor()

# Create a new table
cursor.execute('''
CREATE TABLE IF NOT EXISTS users (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    name TEXT NOT NULL,
    email TEXT UNIQUE NOT NULL,
    age INTEGER
)
''')

# Commit the changes and close the connection
conn.commit()
conn.close()

print("Table 'users' created successfully in 'example.db'.")