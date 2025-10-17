import csv
import re
import random
import string
from pathlib import Path


def format_phone_number(phone_number):
    """
    Format a phone number to (XXX) XXX-XXXX format.
    """
    # Remove all non-digit characters
    digits_only = re.sub(r'\D', '', str(phone_number))
    
    # Check if we have exactly 10 digits, if not try to handle country code
    if len(digits_only) == 11 and digits_only.startswith('1'):
        # Remove leading '1' for US numbers
        digits_only = digits_only[1:]
    elif len(digits_only) == 10:
        # Already correct length
        pass
    else:
        # Return original if not a valid US number
        return phone_number
    
    # Format as (XXX) XXX-XXXX
    if len(digits_only) == 10:
        return f"({digits_only[:3]}) {digits_only[3:6]}-{digits_only[6:]}"
    else:
        return phone_number


def process_csv(input_file, output_file, phone_column_index=0):
    """
    Process a CSV file, format phone numbers, and save to a new file.
    """
    with open(input_file, 'r', newline='', encoding='utf-8') as infile:
        reader = csv.reader(infile)
        rows = list(reader)
    
    # Find the phone column if a name is provided instead of an index
    if isinstance(phone_column_index, str):
        header = rows[0] if rows else []
        try:
            phone_column_index = header.index(phone_column_index)
        except ValueError:
            raise ValueError(f"Column '{phone_column_index}' not found in CSV header")
    
    # Process each row and format phone numbers
    for i, row in enumerate(rows):
        if i > 0 and len(row) > phone_column_index:  # Skip header row
            original_number = row[phone_column_index]
            formatted_number = format_phone_number(original_number)
            row[phone_column_index] = formatted_number
    
    # Write the formatted data to the output file
    with open(output_file, 'w', newline='', encoding='utf-8') as outfile:
        writer = csv.writer(outfile)
        writer.writerows(rows)
    
    print(f"Processed {input_file} and saved to {output_file}")


def generate_random_filename(extension=".py"):
    """
    Generate a random filename with the specified extension.
    """
    letters = string.ascii_letters + string.digits
    random_string = ''.join(random.choice(letters) for _ in range(10))
    return f"{random_string}{extension}"


def create_standalone_script():
    """
    Create a standalone script that can format phone numbers in CSV files.
    """
    script_content = '''import csv
import re
import sys


def format_phone_number(phone_number):
    """
    Format a phone number to (XXX) XXX-XXXX format.
    """
    # Remove all non-digit characters
    digits_only = re.sub(r'\\D', '', str(phone_number))
    
    # Check if we have exactly 10 digits, if not try to handle country code
    if len(digits_only) == 11 and digits_only.startswith('1'):
        # Remove leading '1' for US numbers
        digits_only = digits_only[1:]
    elif len(digits_only) == 10:
        # Already correct length
        pass
    else:
        # Return original if not a valid US number
        return phone_number
    
    # Format as (XXX) XXX-XXXX
    if len(digits_only) == 10:
        return f"({digits_only[:3]}) {digits_only[3:6]}-{digits_only[6:]}"
    else:
        return phone_number


def process_csv(input_file, output_file, phone_column_index=0):
    """
    Process a CSV file, format phone numbers, and save to a new file.
    """
    with open(input_file, 'r', newline='', encoding='utf-8') as infile:
        reader = csv.reader(infile)
        rows = list(reader)
    
    # Find the phone column if a name is provided instead of an index
    if isinstance(phone_column_index, str):
        header = rows[0] if rows else []
        try:
            phone_column_index = header.index(phone_column_index)
        except ValueError:
            raise ValueError(f"Column '{{phone_column_index}}' not found in CSV header")
    
    # Process each row and format phone numbers
    for i, row in enumerate(rows):
        if i > 0 and len(row) > phone_column_index:  # Skip header row
            original_number = row[phone_column_index]
            formatted_number = format_phone_number(original_number)
            row[phone_column_index] = formatted_number
    
    # Write the formatted data to the output file
    with open(output_file, 'w', newline='', encoding='utf-8') as outfile:
        writer = csv.writer(outfile)
        writer.writerows(rows)
    
    print(f"Processed {{}} and saved to {{}}".format(input_file, output_file))


if __name__ == "__main__":
    if len(sys.argv) < 3:
        print("Usage: python format_phone_numbers.py <input_csv> <output_csv> [phone_column_index_or_name]")
        print("Example: python format_phone_numbers.py input.csv output.csv 0")
        print("Example: python format_phone_numbers.py input.csv output.csv phone_number")
        sys.exit(1)
    
    input_file = sys.argv[1]
    output_file = sys.argv[2]
    phone_column = sys.argv[3] if len(sys.argv) > 3 else 0
    
    try:
        process_csv(input_file, output_file, phone_column)
    except Exception as e:
        print(f"Error: {{}}".format(e))
        sys.exit(1)
'''
    
    # Generate a random filename
    random_filename = generate_random_filename(".py")
    
    # Write the script to the random filename
    with open(random_filename, 'w', encoding='utf-8') as f:
        f.write(script_content)
    
    print(f"Standalone script created: {random_filename}")
    return random_filename


if __name__ == "__main__":
    import sys
    
    if len(sys.argv) < 3:
        print("Usage: python format_phone_numbers.py <input_csv> <output_csv> [phone_column_index_or_name]")
        print("Example: python format_phone_numbers.py input.csv output.csv 0")
        print("Example: python format_phone_numbers.py input.csv output.csv phone_number")
        sys.exit(1)
    
    input_file = sys.argv[1]
    output_file = sys.argv[2]
    phone_column = sys.argv[3] if len(sys.argv) > 3 else 0
    
    try:
        process_csv(input_file, output_file, phone_column)
        create_standalone_script()
    except Exception as e:
        print(f"Error: {e}")
        sys.exit(1)