#!/usr/bin/env python3
"""
MySQL SELECT Query Script
This script connects to a MySQL database and executes a SELECT query.
"""

import mysql.connector
from mysql.connector import Error
import os
import random
import string

def connect_to_mysql():
    """
    Establish a connection to the MySQL database.
    You can modify the connection parameters as needed.
    """
    try:
        # Connection parameters - modify these as needed
        connection = mysql.connector.connect(
            host=os.getenv('MYSQL_HOST', 'localhost'),
            database=os.getenv('MYSQL_DATABASE', 'your_database'),
            user=os.getenv('MYSQL_USER', 'your_username'),
            password=os.getenv('MYSQL_PASSWORD', 'your_password')
        )
        
        if connection.is_connected():
            print("Successfully connected to MySQL database")
            return connection
    except Error as e:
        print(f"Error while connecting to MySQL: {e}")
        return None

def execute_select_query(connection, query):
    """
    Execute a SELECT query on the provided connection.
    """
    try:
        cursor = connection.cursor()
        cursor.execute(query)
        
        # Fetch all records
        records = cursor.fetchall()
        
        # Get column names
        column_names = [desc[0] for desc in cursor.description]
        print(f"Column names: {column_names}")
        
        print(f"Total number of rows: {cursor.rowcount}")
        
        # Print the records
        for row in records:
            print(row)
            
        return records
        
    except Error as e:
        print(f"Error while executing SELECT query: {e}")
        return None
    finally:
        if cursor:
            cursor.close()

def main():
    """
    Main function to connect to MySQL and execute a SELECT query.
    """
    connection = connect_to_mysql()
    
    if connection and connection.is_connected():
        try:
            # Example SELECT query - modify this as needed
            select_query = "SELECT * FROM your_table LIMIT 10;"  # Change this query as needed
            
            print(f"Executing query: {select_query}")
            execute_select_query(connection, select_query)
            
        finally:
            # Close the connection
            if connection.is_connected():
                connection.close()
                print("MySQL connection is closed")

if __name__ == "__main__":
    main()