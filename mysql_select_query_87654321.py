#!/usr/bin/env python3
"""
MySQL SELECT Query Script
This script connects to a MySQL database and executes a SELECT query.
"""

import mysql.connector
from mysql.connector import Error
import os
import sys


def connect_and_select():
    """
    Connects to MySQL database and executes a SELECT query
    """
    connection = None
    cursor = None
    
    try:
        # Database connection parameters
        # These can be modified or read from environment variables
        host = os.getenv('DB_HOST', 'localhost')
        database = os.getenv('DB_NAME', 'your_database')
        user = os.getenv('DB_USER', 'your_username')
        password = os.getenv('DB_PASSWORD', 'your_password')
        port = int(os.getenv('DB_PORT', 3306))
        
        # Establish connection
        connection = mysql.connector.connect(
            host=host,
            database=database,
            user=user,
            password=password,
            port=port
        )
        
        if connection.is_connected():
            print(f"Successfully connected to MySQL database: {database}")
            
            # Create cursor object
            cursor = connection.cursor()
            
            # Execute a SELECT query
            # You can modify this query as needed
            select_query = "SELECT * FROM information_schema.tables LIMIT 10;"
            cursor.execute(select_query)
            
            # Fetch all records
            records = cursor.fetchall()
            
            # Get column names
            column_names = [desc[0] for desc in cursor.description]
            print(f"Columns: {column_names}")
            print("-" * 50)
            
            # Print the records
            for row in records:
                print(row)
                
            print(f"\nTotal records fetched: {len(records)}")
            
    except Error as e:
        print(f"Error while connecting to MySQL: {e}")
        print("Make sure MySQL is running and credentials are correct")
        
    finally:
        # Close connections
        if connection and connection.is_connected():
            if cursor:
                cursor.close()
            connection.close()
            print("\nMySQL connection is closed")


def main():
    """
    Main function to run the script
    """
    print("Starting MySQL SELECT query execution...")
    connect_and_select()


if __name__ == "__main__":
    main()