import psycopg2
from psycopg2 import sql
import random
import string

def connect_to_postgres(host="localhost", database="your_database", user="your_username", password="your_password", port="5432"):
    """
    Connect to PostgreSQL database using psycopg2
    """
    connection = None
    cursor = None
    
    try:
        print("Attempting to connect to PostgreSQL...")
        
        # Connection parameters - these would need to be updated with actual values
        connection = psycopg2.connect(
            host=host,
            database=database,
            user=user,
            password=password,
            port=port
        )
        
        # Create a cursor object
        cursor = connection.cursor()
        
        # Execute a simple query to test the connection
        cursor.execute("SELECT version();")
        db_version = cursor.fetchone()
        print("Successfully connected to PostgreSQL database!")
        print(f"PostgreSQL version: {db_version[0]}")
        
        # Additional example operations
        # List all tables
        cursor.execute("SELECT table_name FROM information_schema.tables WHERE table_schema = 'public';")
        tables = cursor.fetchall()
        print(f"Tables in database: {[table[0] for table in tables]}")
        
        # Close the cursor and connection
        if cursor:
            cursor.close()
        if connection:
            connection.close()
        print("PostgreSQL connection closed.")
        
    except psycopg2.OperationalError as e:
        print(f"Operational error connecting to PostgreSQL: {e}")
    except psycopg2.Error as e:
        print(f"Error while connecting to PostgreSQL: {e}")
    finally:
        # Ensure connection is closed even if an error occurs
        if cursor:
            cursor.close()
        if connection:
            connection.close()

if __name__ == "__main__":
    connect_to_postgres()