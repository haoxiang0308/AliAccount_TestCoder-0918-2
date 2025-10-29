import sqlite3
import random
import string

def create_table():
    # Connect to SQLite database (creates it if it doesn't exist)
    conn = sqlite3.connect('example.db')
    cursor = conn.cursor()
    
    # Create a sample table
    cursor.execute('''
        CREATE TABLE IF NOT EXISTS users (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            name TEXT NOT NULL,
            email TEXT UNIQUE NOT NULL,
            age INTEGER,
            created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
        )
    ''')
    
    print("Table 'users' created successfully!")
    
    # Commit changes and close connection
    conn.commit()
    conn.close()

def insert_sample_data():
    # Connect to the database
    conn = sqlite3.connect('example.db')
    cursor = conn.cursor()
    
    # Insert some sample data
    sample_users = [
        ('John Doe', 'john@example.com', 30),
        ('Jane Smith', 'jane@example.com', 25),
        ('Bob Johnson', 'bob@example.com', 35)
    ]
    
    cursor.executemany('''
        INSERT OR IGNORE INTO users (name, email, age)
        VALUES (?, ?, ?)
    ''', sample_users)
    
    print(f"Inserted {len(sample_users)} sample records!")
    
    conn.commit()
    conn.close()

if __name__ == "__main__":
    create_table()
    insert_sample_data()
    print("Database setup completed!")