import sqlite3
import random
import string

def generate_random_filename():
  return ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + '.py'

def generate_script_content():
    sql_command = '''CREATE TABLE IF NOT EXISTS users (
        id INTEGER PRIMARY KEY,
        name TEXT NOT NULL,
        email TEXT UNIQUE NOT NULL
    )'''
    script_content = f'''import sqlite3

def create_table():
    conn = sqlite3.connect('example.db')
    cursor = conn.cursor()
    cursor.execute(\"\"\"{sql_command}\"\"\")
    conn.commit()
    conn.close()

if __name__ == '__main__':
    create_table()
'''
    return script_content

if __name__ == '__main__':
    filename = generate_random_filename()
    script_content = generate_script_content()
    with open(filename, 'w') as f:
        f.write(script_content)
    print(filename)
