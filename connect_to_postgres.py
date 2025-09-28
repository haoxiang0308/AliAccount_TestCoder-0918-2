"""
A Python script to connect to a PostgreSQL database using psycopg2.
"""

import psycopg2
from psycopg2 import sql

# --- Database Connection Configuration ---
# It's recommended to use environment variables for sensitive data.
DB_CONFIG = {
    'host': 'localhost',      # Replace with your host
    'database': 'mydb',       # Replace with your database name
    'user': 'myuser',         # Replace with your username
    'password': 'mypassword', # Replace with your password
    'port': 5432,             # Default PostgreSQL port
}

def connect_to_db(config):
    """
    Attempts to connect to the PostgreSQL database using the provided configuration.

    Args:
        config (dict): A dictionary containing connection parameters.

    Returns:
        connection: A psycopg2 connection object if successful, None otherwise.
    """
    try:
        print("Attempting to connect to PostgreSQL...")
        connection = psycopg2.connect(**config)
        print("Connection successful!")
        return connection
    except psycopg2.OperationalError as e:
        print(f"Operational Error: Could not connect to the database. {e}")
    except psycopg2.Error as e:
        print(f"General Error: An error occurred while connecting to the database. {e}")
    return None

def main():
    """
    Main function to establish the database connection and perform basic operations.
    """
    conn = connect_to_db(DB_CONFIG)

    if conn:
        try:
            # Create a cursor object
            cursor = conn.cursor()

            # Execute a simple query
            cursor.execute('SELECT version();')
            db_version = cursor.fetchone()
            print(f"PostgreSQL Database Version: {db_version[0]}")

            # Close the cursor
            cursor.close()

        except psycopg2.Error as e:
            print(f"Error executing query: {e}")
        finally:
            # Close the database connection
            conn.close()
            print("Database connection closed.")

if __name__ == "__main__":
    main()