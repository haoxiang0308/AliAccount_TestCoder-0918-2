import sqlite3
import random
import string

def generate_random_string(length=10):
    """Generates a random string of lowercase letters and digits."""
    return ''.join(random.choice(string.ascii_lowercase + string.digits) for _ in range(length))

def create_sqlite_table():
    """Connects to a SQLite database and creates a table."""
    # Generate a random database filename
    db_filename = f"example_{generate_random_string()}.db"

    # Connect to the database (creates it if it doesn't exist)
    conn = sqlite3.connect(db_filename)
    cursor = conn.cursor()

    # Define the table name and schema
    table_name = f"users_{generate_random_string(8)}"
    create_table_sql = f"""
        CREATE TABLE IF NOT EXISTS {table_name} (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            name TEXT NOT NULL,
            email TEXT UNIQUE NOT NULL,
            created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
        );
    """

    # Execute the SQL command to create the table
    cursor.execute(create_table_sql)

    # Commit the changes and close the connection
    conn.commit()
    conn.close()

    print(f"Table '{table_name}' created successfully in database '{db_filename}'.")

if __name__ == "__main__":
    create_sqlite_table()
