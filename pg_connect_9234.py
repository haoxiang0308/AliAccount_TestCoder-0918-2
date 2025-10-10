"""
This script demonstrates how to connect to a PostgreSQL database using psycopg2.
Make sure to install psycopg2-binary before running: pip install psycopg2-binary
"""
import psycopg2
from psycopg2 import sql

# Database connection parameters
DB_CONFIG = {
    'dbname': 'your_database_name',
    'user': 'your_username',
    'password': 'your_password',
    'host': 'localhost',  # or your database server address
    'port': '5432'        # default PostgreSQL port
}

def connect_to_db():
    """Connects to the PostgreSQL database using parameters from DB_CONFIG."""
    try:
        print("Attempting to connect to the database...")
        connection = psycopg2.connect(**DB_CONFIG)
        print("Connection successful!")
        return connection
    except psycopg2.OperationalError as e:
        print(f"Error connecting to database: {e}")
        return None
    except psycopg2.Error as e:
        print(f"A database error occurred: {e}")
        return None

def main():
    """Main function to demonstrate the connection."""
    conn = connect_to_db()
    if conn:
        try:
            cursor = conn.cursor()
            # Example query
            cursor.execute("SELECT version();")
            db_version = cursor.fetchone()
            print(f"PostgreSQL Database Version: {db_version[0]}")
        except psycopg2.Error as e:
            print(f"An error occurred during the query: {e}")
        finally:
            # Close the cursor and connection
            if cursor:
                cursor.close()
            if conn:
                conn.close()
                print("Database connection closed.")

if __name__ == "__main__":
    main()