#!/usr/bin/env python3
"""
MySQL SELECT Query Executor
This script connects to a MySQL database and executes a SELECT query.
"""

import mysql.connector
from mysql.connector import Error

def connect_and_query():
    """Connect to MySQL database and execute SELECT query"""
    connection = None
    try:
        # Database connection parameters
        connection = mysql.connector.connect(
            host='localhost',       # Replace with your host
            database='test_db',     # Replace with your database name
            user='your_username',   # Replace with your username
            password='your_password' # Replace with your password
        )
        
        if connection.is_connected():
            print("Successfully connected to MySQL database")
            
            # Create cursor object
            cursor = connection.cursor()
            
            # Execute SELECT query
            query = "SELECT * FROM your_table LIMIT 10"  # Replace with your table name
            cursor.execute(query)
            
            # Fetch all rows
            records = cursor.fetchall()
            
            print(f"Total number of rows: {cursor.rowcount}")
            
            # Print rows
            for row in records:
                print(row)
                
    except Error as e:
        print(f"Error while connecting to MySQL: {e}")
        
    finally:
        # Close connection
        if connection and connection.is_connected():
            cursor.close()
            connection.close()
            print("MySQL connection is closed")

if __name__ == "__main__":
    connect_and_query()
