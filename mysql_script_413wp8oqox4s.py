import mysql.connector
from mysql.connector import Error

def execute_mysql_select():
    try:
        # Establish MySQL connection
        connection = mysql.connector.connect(
            host='localhost',  # Update with your host
            database='test_db',  # Update with your database
            user='root',  # Update with your username
            password='password'  # Update with your password
        )
        
        if connection.is_connected():
            cursor = connection.cursor()
            
            # Execute SELECT query
            query = "SELECT * FROM information_schema.tables LIMIT 5;"
            cursor.execute(query)
            
            # Fetch and print results
            records = cursor.fetchall()
            print(f'Found {len(records)} records')
            for record in records:
                print(record)
                
    except Error as e:
        print(f'Error: {{e}}')
    finally:
        if connection.is_connected():
            cursor.close()
            connection.close()

if __name__ == '__main__':
    execute_mysql_select()
