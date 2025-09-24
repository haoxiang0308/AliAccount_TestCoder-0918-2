import sqlite3
import random
import string

def create_random_table_name():
    """Generates a random table name."""
    return 'table_' + ''.join(random.choices(string.ascii_lowercase + string.digits, k=8))

def create_table_in_db(db_path, table_name):
    """Connects to the SQLite database and creates a table."""
    conn = sqlite3.connect(db_path)
    cursor = conn.cursor()

    # Example schema: id (INTEGER PRIMARY KEY), name (TEXT), value (REAL)
    create_table_sql = f"""
    CREATE TABLE IF NOT EXISTS {table_name} (
        id INTEGER PRIMARY KEY,
        name TEXT NOT NULL,
        value REAL
    );
    """
    cursor.execute(create_table_sql)
    conn.commit()
    conn.close()
    print(f"Table '{table_name}' created successfully in {db_path}.")

if __name__ == "__main__":
    # Example usage
    DATABASE_PATH = "example.db"
    table_name = create_random_table_name()
    create_table_in_db(DATABASE_PATH, table_name)
