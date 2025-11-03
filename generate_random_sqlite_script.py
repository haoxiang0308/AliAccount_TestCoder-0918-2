import random
import string
import os

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def create_sqlite_script(filename):
    """Create a Python script that creates a SQLite table"""
    script_content = '''import sqlite3
import random
import string

def create_connection(db_file):
    """Create a database connection to the SQLite database specified by db_file"""
    conn = None
    try:
        conn = sqlite3.connect(db_file)
        print(f"Connected to {db_file}, sqlite3 version: {sqlite3.version}")
    except sqlite3.Error as e:
        print(f"Error connecting to database: {e}")
    return conn

def create_table(conn):
    """Create a sample table in the database"""
    try:
        cursor = conn.cursor()
        cursor.execute("""
            CREATE TABLE IF NOT EXISTS products (
                id INTEGER PRIMARY KEY AUTOINCREMENT,
                name TEXT NOT NULL,
                price REAL,
                category TEXT,
                created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
            )
        """)
        conn.commit()
        print("Table 'products' created successfully")
    except sqlite3.Error as e:
        print(f"Error creating table: {e}")

def main():
    # Generate a random database name
    random_db_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=8)) + '.db'
    
    # Create a connection to the database
    conn = create_connection(random_db_name)
    
    if conn is not None:
        # Create the table
        create_table(conn)
        
        # Close the connection
        conn.close()
        print(f"Connection to {random_db_name} closed")
    else:
        print("Error: Cannot create database connection")

if __name__ == '__main__':
    main()
'''
    with open(filename, 'w') as f:
        f.write(script_content)
    print(f"Created SQLite script: {filename}")

def main():
    # Generate a random Python filename
    random_filename = generate_random_filename()
    
    # Create the SQLite script with the random name
    create_sqlite_script(random_filename)
    
    print(f"Successfully generated a Python script that creates a SQLite table: {random_filename}")

if __name__ == '__main__':
    main()