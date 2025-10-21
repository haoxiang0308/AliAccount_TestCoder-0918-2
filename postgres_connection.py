import psycopg2
from psycopg2 import sql
import random
import string

def connect_to_postgres():
    """
    Connect to PostgreSQL database using psycopg2
    """
    try:
        # Database connection parameters
        connection = psycopg2.connect(
            host="localhost",          # Change this to your host
            database="your_database",  # Change this to your database name
            user="your_username",      # Change this to your username
            password="your_password"   # Change this to your password
        )
        
        print("Successfully connected to PostgreSQL database")
        
        # Create a cursor object
        cursor = connection.cursor()
        
        # Execute a simple query to test the connection
        cursor.execute("SELECT version();")
        db_version = cursor.fetchone()
        print(f"PostgreSQL database version: {db_version[0]}")
        
        # Close the cursor and connection
        cursor.close()
        connection.close()
        
        return True
        
    except psycopg2.Error as e:
        print(f"Error connecting to PostgreSQL: {e}")
        return False

def generate_random_filename():
    """
    Generate a random filename with .py extension
    """
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"postgres_conn_{random_string}.py"

if __name__ == "__main__":
    # Generate a random filename
    random_filename = generate_random_filename()
    print(f"Saving PostgreSQL connection script to: {random_filename}")
    
    # Save this script to the randomly named file
    with open(random_filename, 'w') as f:
        f.write('''import psycopg2
from psycopg2 import sql

def connect_to_postgres():
    """
    Connect to PostgreSQL database using psycopg2
    """
    try:
        # Database connection parameters
        connection = psycopg2.connect(
            host="localhost",          # Change this to your host
            database="your_database",  # Change this to your database name
            user="your_username",      # Change this to your username
            password="your_password"   # Change this to your password
        )
        
        print("Successfully connected to PostgreSQL database")
        
        # Create a cursor object
        cursor = connection.cursor()
        
        # Execute a simple query to test the connection
        cursor.execute("SELECT version();")
        db_version = cursor.fetchone()
        print(f"PostgreSQL database version: {db_version[0]}")
        
        # Close the cursor and connection
        cursor.close()
        connection.close()
        
        return True
        
    except psycopg2.Error as e:
        print(f"Error connecting to PostgreSQL: {e}")
        return False

if __name__ == "__main__":
    connect_to_postgres()
''')
    
    print(f"PostgreSQL connection script saved to {random_filename}")
    connect_to_postgres()