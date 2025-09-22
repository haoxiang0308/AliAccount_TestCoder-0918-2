import xml.etree.ElementTree as ET
import random
import string

# Generate a random file name
def generate_random_filename():
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_string}.xml"

# Create book XML structure
def create_book_xml():
    # Create root element
    book = ET.Element("book")
    
    # Add child elements
    title = ET.SubElement(book, "title")
    title.text = "The Great Gatsby"
    
    author = ET.SubElement(book, "author")
    author.text = "F. Scott Fitzgerald"
    
    isbn = ET.SubElement(book, "isbn")
    isbn.text = "978-0-7432-7356-5"
    
    # Create tree and write to file
    tree = ET.ElementTree(book)
    filename = generate_random_filename()
    
    tree.write(filename, encoding="utf-8", xml_declaration=True)
    print(f"XML file '{filename}' created successfully!")
    
    # Display the content
    with open(filename, 'r') as file:
        content = file.read()
        print("\nFile content:")
        print(content)

if __name__ == "__main__":
    create_book_xml()