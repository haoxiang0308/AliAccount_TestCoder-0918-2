import mysql.connector
import random
import string

def generate_random_string(length=8):
    """Generate a random string of fixed length."""
    letters = string.ascii_lowercase
    return ''.join(random.choice(letters) for i in range(length))

def connect_to_database():
    """Create a connection to the MySQL database."""
    try:
        connection = mysql.connector.connect(
            host='localhost',
            database='testdb',
            user='root',
            password='password'
        )
        return connection
    except mysql.connector.Error as e:
        print(f"Error connecting to MySQL: {e}")
        return None

def execute_select_query(connection, query):
    """Execute a SELECT query and return the results."""
    try:
        cursor = connection.cursor()
        cursor.execute(query)
        results = cursor.fetchall()
        cursor.close()
        return results
    except mysql.connector.Error as e:
        print(f"Error executing query: {e}")
        return None

def main():
    # Connect to the database
    connection = connect_to_database()
    if not connection:
        return
    
    # Define the SELECT query
    query = "SELECT * FROM users"
    
    # Execute the query
    results = execute_select_query(connection, query)
    
    # Display results
    if results:
        print("Query results:")
        for row in results:
            print(row)
    else:
        print("No results found or error occurred.")
    
    # Close the connection
    connection.close()

if __name__ == "__main__":
    main()