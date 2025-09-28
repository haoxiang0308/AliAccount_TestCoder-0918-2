import psycopg2
from psycopg2 import sql

def connect_to_db():
    """Connects to the PostgreSQL database."""
    try:
        # Replace these connection parameters with your actual database credentials
        connection = psycopg2.connect(
            host="localhost",      # Database host
            database="your_db",    # Database name
            user="your_user",      # Username
            password="your_pass",  # Password
            port="5432"            # Port number (default is 5432)
        )
        print("Successfully connected to PostgreSQL!")
        return connection
    except psycopg2.Error as e:
        print(f"Error connecting to PostgreSQL: {e}")
        return None

if __name__ == "__main__":
    conn = connect_to_db()
    if conn:
        # Example: Print PostgreSQL version
        cur = conn.cursor()
        cur.execute('SELECT version();')
        db_version = cur.fetchone()
        print(f"PostgreSQL Database Version: {db_version[0]}")
        cur.close()
        conn.close()
        print("Connection closed.")
    else:
        print("Failed to establish a connection.")