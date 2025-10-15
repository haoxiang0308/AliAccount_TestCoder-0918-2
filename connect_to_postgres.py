import psycopg2
from psycopg2 import sql

def connect_to_db():
    """Connects to the PostgreSQL database server."""
    conn = None
    try:
        # Connect to the PostgreSQL server
        conn = psycopg2.connect(
            host="localhost",      # or the server's IP address
            database="your_db_name",
            user="your_username",
            password="your_password"
        )
        print("Connected to PostgreSQL database!")
        return conn
    except psycopg2.OperationalError as e:
        print(f"Error connecting to PostgreSQL: {e}")
        return conn # Returns None if connection fails

def list_tables(conn):
    """Lists all tables in the public schema."""
    cur = conn.cursor()
    cur.execute(
        "SELECT table_name FROM information_schema.tables WHERE table_schema = 'public';"
    )
    rows = cur.fetchall()
    print("Tables in 'public' schema:")
    for row in rows:
        print(row[0])
    cur.close()

if __name__ == '__main__':
    connection = connect_to_db()
    if connection:
        list_tables(connection)
        connection.close()
        print("Connection closed.")