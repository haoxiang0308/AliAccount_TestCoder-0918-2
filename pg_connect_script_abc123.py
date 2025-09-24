import psycopg2
from psycopg2 import sql

# Database connection parameters
DB_NAME = "your_database_name"
DB_USER = "your_username"
DB_PASSWORD = "your_password"
DB_HOST = "localhost"  # or your database server address
DB_PORT = "5432"       # default PostgreSQL port

def connect_to_db():
    """Connects to the PostgreSQL database and returns the connection object."""
    try:
        connection = psycopg2.connect(
            database=DB_NAME,
            user=DB_USER,
            password=DB_PASSWORD,
            host=DB_HOST,
            port=DB_PORT
        )
        print("Successfully connected to PostgreSQL database!")
        return connection
    except psycopg2.OperationalError as e:
        print(f"Error connecting to PostgreSQL database: {e}")
        return None

if __name__ == "__main__":
    conn = connect_to_db()
    if conn:
        # Example: Create a cursor and execute a simple query
        cursor = conn.cursor()
        cursor.execute("SELECT version();")
        db_version = cursor.fetchone()
        print(f"PostgreSQL database version: {db_version[0]}")
        cursor.close()
        conn.close()
        print("Database connection closed.")
    else:
        print("Could not establish a database connection.")