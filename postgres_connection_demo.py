#!/usr/bin/env python3
"""
PostgreSQL Connection Script
This script demonstrates how to connect to a PostgreSQL database using psycopg2.
"""

import psycopg2
from psycopg2 import sql
import random
import string
import os
from dotenv import load_dotenv

# Load environment variables from .env file (if it exists)
load_dotenv()

# Database connection parameters
# In production, these should be stored in environment variables
DB_HOST = os.getenv('DB_HOST', 'localhost')
DB_PORT = os.getenv('DB_PORT', '5432')
DB_NAME = os.getenv('DB_NAME', 'postgres')
DB_USER = os.getenv('DB_USER', 'postgres')
DB_PASSWORD = os.getenv('DB_PASSWORD', 'postgres')

def generate_random_string(length=10):
    """Generate a random string of fixed length."""
    letters = string.ascii_lowercase
    return ''.join(random.choice(letters) for i in range(length))

def connect_to_db():
    """Establish a connection to the PostgreSQL database."""
    try:
        # Connect to PostgreSQL database
        connection = psycopg2.connect(
            host=DB_HOST,
            port=DB_PORT,
            database=DB_NAME,
            user=DB_USER,
            password=DB_PASSWORD
        )
        
        print("Successfully connected to PostgreSQL database")
        return connection
        
    except psycopg2.Error as e:
        print(f"Error connecting to PostgreSQL: {e}")
        return None

def create_sample_table(connection):
    """Create a sample table for demonstration."""
    try:
        cursor = connection.cursor()
        
        # Create table query
        create_table_query = '''
        CREATE TABLE IF NOT EXISTS sample_data (
            id SERIAL PRIMARY KEY,
            name VARCHAR(100) NOT NULL,
            value INTEGER,
            created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
        );
        '''
        
        cursor.execute(create_table_query)
        connection.commit()
        print("Sample table created successfully")
        
        cursor.close()
        
    except psycopg2.Error as e:
        print(f"Error creating table: {e}")

def insert_sample_data(connection):
    """Insert some sample data into the table."""
    try:
        cursor = connection.cursor()
        
        # Insert sample data
        insert_query = '''
        INSERT INTO sample_data (name, value) VALUES (%s, %s);
        '''
        
        # Generate some sample data
        for i in range(5):
            name = f"Item_{generate_random_string(5)}"
            value = random.randint(1, 100)
            cursor.execute(insert_query, (name, value))
        
        connection.commit()
        print("Sample data inserted successfully")
        
        cursor.close()
        
    except psycopg2.Error as e:
        print(f"Error inserting data: {e}")

def fetch_data(connection):
    """Fetch and display data from the table."""
    try:
        cursor = connection.cursor()
        
        # Select all data from the table
        select_query = "SELECT * FROM sample_data;"
        cursor.execute(select_query)
        
        # Fetch all rows
        rows = cursor.fetchall()
        
        print("\nData from sample_data table:")
        print("-" * 50)
        for row in rows:
            print(f"ID: {row[0]}, Name: {row[1]}, Value: {row[2]}, Created: {row[3]}")
        
        cursor.close()
        
    except psycopg2.Error as e:
        print(f"Error fetching data: {e}")

def main():
    """Main function to demonstrate PostgreSQL connection."""
    print("PostgreSQL Connection Demo")
    print("=" * 30)
    
    # Connect to database
    connection = connect_to_db()
    
    if connection:
        # Create sample table
        create_sample_table(connection)
        
        # Insert sample data
        insert_sample_data(connection)
        
        # Fetch and display data
        fetch_data(connection)
        
        # Close the connection
        connection.close()
        print("\nDatabase connection closed")

if __name__ == "__main__":
    main()