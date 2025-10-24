#!/usr/bin/env python3
"""
PostgreSQL Connection Script using psycopg2
"""

import psycopg2
from psycopg2 import sql
import os


def connect_to_postgresql():
    """
    Connect to PostgreSQL database using psycopg2
    """
    try:
        # Database connection parameters
        # These can be set as environment variables for security
        conn_params = {
            'host': os.getenv('DB_HOST', 'localhost'),
            'database': os.getenv('DB_NAME', 'postgres'),
            'user': os.getenv('DB_USER', 'postgres'),
            'password': os.getenv('DB_PASSWORD', 'password'),
            'port': os.getenv('DB_PORT', '5432')
        }
        
        # Establish connection
        connection = psycopg2.connect(**conn_params)
        
        # Create a cursor object
        cursor = connection.cursor()
        
        # Test the connection by executing a simple query
        cursor.execute('SELECT version();')
        db_version = cursor.fetchone()
        print(f"Successfully connected to PostgreSQL database!")
        print(f"PostgreSQL version: {db_version[0]}")
        
        # Close cursor and connection
        cursor.close()
        connection.close()
        
        return True
        
    except psycopg2.Error as error:
        print(f"Error connecting to PostgreSQL: {error}")
        return False
    except Exception as e:
        print(f"Unexpected error: {e}")
        return False


def execute_query(connection, query):
    """
    Execute a given SQL query on the PostgreSQL database
    """
    try:
        cursor = connection.cursor()
        cursor.execute(query)
        result = cursor.fetchall()
        cursor.close()
        return result
    except psycopg2.Error as error:
        print(f"Error executing query: {error}")
        return None


def insert_data(connection, table_name, data):
    """
    Insert data into a specified table
    """
    try:
        cursor = connection.cursor()
        # Using sql module for safe query construction
        insert_query = sql.SQL("INSERT INTO {} VALUES ({})").format(
            sql.Identifier(table_name),
            sql.Placeholder()
        )
        cursor.execute(insert_query, data)
        connection.commit()
        cursor.close()
        print("Data inserted successfully")
    except psycopg2.Error as error:
        print(f"Error inserting data: {error}")
        connection.rollback()


if __name__ == "__main__":
    print("Attempting to connect to PostgreSQL database...")
    success = connect_to_postgresql()
    if success:
        print("Connection test completed successfully!")
    else:
        print("Connection test failed!")