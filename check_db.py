import sqlite3

# Connect to the database
conn = sqlite3.connect('/workspace/apsflrzp.db')
cursor = conn.cursor()

# Get table info
cursor.execute("PRAGMA table_info(employees);")
columns = cursor.fetchall()

print("Table 'employees' has the following structure:")
for column in columns:
    print(f"Column: {column[1]}, Type: {column[2]}, Not Null: {bool(column[3])}, Primary Key: {bool(column[5])}")

# Count rows
cursor.execute("SELECT COUNT(*) FROM employees;")
count = cursor.fetchone()[0]
print(f"\nTotal rows in 'employees' table: {count}")

conn.close()