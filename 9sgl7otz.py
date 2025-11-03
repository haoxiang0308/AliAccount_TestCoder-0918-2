import sqlite3
import random
import string

def create_products_table():
    # Generate a random database name
    db_name = 'products_' + ''.join(random.choices(string.ascii_lowercase + string.digits, k=6)) + '.db'
    
    # Connect to SQLite database
    conn = sqlite3.connect(db_name)
    cursor = conn.cursor()
    
    # Create a products table
    table_name = 'products'
    cursor.execute(f'''
        CREATE TABLE IF NOT EXISTS {table_name} (
            product_id INTEGER PRIMARY KEY AUTOINCREMENT,
            product_name TEXT NOT NULL,
            price REAL NOT NULL,
            quantity INTEGER DEFAULT 0,
            category TEXT,
            date_added TIMESTAMP DEFAULT CURRENT_TIMESTAMP
        )
    ''')
    
    # Insert sample product data
    products = [
        ('Laptop', 999.99, 10, 'Electronics'),
        ('Coffee Mug', 12.50, 50, 'Kitchen'),
        ('Book', 24.99, 25, 'Education'),
        ('Headphones', 79.99, 15, 'Electronics')
    ]
    
    cursor.executemany(
        f'INSERT INTO {table_name} (product_name, price, quantity, category) VALUES (?, ?, ?, ?)', 
        products
    )
    
    # Commit changes and close connection
    conn.commit()
    conn.close()
    
    print(f"Created database '{db_name}' with table '{table_name}' containing {len(products)} products.")

if __name__ == "__main__":
    create_products_table()