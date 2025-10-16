import psycopg2
from psycopg2 import sql
import os
from typing import Optional

def connect_to_postgres(
    host: str = "localhost",
    database: str = "postgres",
    user: str = "postgres",
    password: str = "",
    port: str = "5432"
) -> Optional[psycopg2.extensions.connection]:
    """
    Connect to a PostgreSQL database using psycopg2.
    
    Args:
        host: Database host address
        database: Database name
        user: Database user
        password: Database password
        port: Database port
    
    Returns:
        Connection object if successful, None otherwise
    """
    try:
        # Create connection string
        connection = psycopg2.connect(
            host=host,
            database=database,
            user=user,
            password=password,
            port=port
        )
        
        print("Successfully connected to PostgreSQL database!")
        return connection
        
    except psycopg2.Error as e:
        print(f"Error connecting to PostgreSQL: {e}")
        return None

def test_connection():
    """Test the PostgreSQL connection with environment variables or defaults."""
    # You can set these as environment variables for security
    db_host = os.getenv('DB_HOST', 'localhost')
    db_name = os.getenv('DB_NAME', 'postgres')
    db_user = os.getenv('DB_USER', 'postgres')
    db_pass = os.getenv('DB_PASSWORD', '')  # Better to use environment variable
    db_port = os.getenv('DB_PORT', '5432')
    
    # Establish connection
    conn = connect_to_postgres(
        host=db_host,
        database=db_name,
        user=db_user,
        password=db_pass,
        port=db_port
    )
    
    if conn:
        try:
            # Create a cursor to perform database operations
            cursor = conn.cursor()
            
            # Execute a simple query
            cursor.execute('SELECT version();')
            db_version = cursor.fetchone()
            print(f"PostgreSQL version: {db_version[0]}")
            
            # Close cursor and connection
            cursor.close()
            conn.close()
            print("Connection closed.")
            
        except psycopg2.Error as e:
            print(f"Error executing query: {e}")
            if conn:
                conn.close()

if __name__ == "__main__":
    test_connection()