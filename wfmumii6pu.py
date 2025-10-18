#!/usr/bin/env python3
"""
Python script that creates a SQLite table.
This script creates a database file and a sample table with some data.
"""

import sqlite3
import os

def create_database_and_table():
    """Create a SQLite database and a sample table."""
    # Database file name
    db_name = "sample_database.db"
    
    # Connect to SQLite database (creates it if it doesn't exist)
    conn = sqlite3.connect(db_name)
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
    
    # Insert some sample data
    sample_data = [
        ("John Doe", "john@example.com", 30),
        ("Jane Smith", "jane@example.com", 25),
        ("Bob Johnson", "bob@example.com", 35)
    ]
    
    cursor.executemany(
        "INSERT OR IGNORE INTO users (name, email, age) VALUES (?, ?, ?)", 
        sample_data
    )
    
    # Commit changes and close connection
    conn.commit()
    conn.close()
    
    print(f"Database '{db_name}' created successfully!")
    print(f"Table 'users' created with {len(sample_data)} sample records.")
    
    # Show the created table structure
    conn = sqlite3.connect(db_name)
    cursor = conn.cursor()
    
    cursor.execute("SELECT name, sql FROM sqlite_master WHERE type='table' AND name='users';")
    table_info = cursor.fetchone()
    print(f"\nTable structure:\n{table_info[1]}")
    
    # Show sample data
    cursor.execute("SELECT * FROM users;")
    rows = cursor.fetchall()
    print(f"\nSample data in the table:")
    for row in rows:
        print(row)
    
    conn.close()

if __name__ == "__main__":
    create_database_and_table()
    print("\nThe SQLite table has been successfully created!")