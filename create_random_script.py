#!/usr/bin/env python3
"""
Script to create a randomly named Python file with BeautifulSoup scraping functionality
"""

import random
import string
import os

def generate_random_filename(extension=".py"):
    """
    Generate a random filename with the given extension.
    
    Args:
        extension (str): The file extension to use
        
    Returns:
        str: A random filename
    """
    letters = string.ascii_lowercase + string.digits
    random_part = ''.join(random.choice(letters) for _ in range(10))
    return f"scraped_titles_{random_part}{extension}"

def create_beautifulsoup_script(filename):
    """
    Create a Python script with BeautifulSoup functionality and save it to the given filename.
    
    Args:
        filename (str): The filename to save the script to
    """
    script_content = '''#!/usr/bin/env python3
"""
Web Scraper for Page Titles
This script scrapes page titles from a given URL using BeautifulSoup.
"""

import requests
from bs4 import BeautifulSoup

def scrape_page_title(url):
    """
    Scrape the title of a webpage from the given URL.
    
    Args:
        url (str): The URL to scrape
        
    Returns:
        str: The title of the webpage or an error message
    """
    try:
        # Send GET request to the URL
        headers = {
            'User-Agent': 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/91.0.4472.124 Safari/537.36'
        }
        response = requests.get(url, headers=headers)
        response.raise_for_status()  # Raise an exception for bad status codes
        
        # Parse the HTML content
        soup = BeautifulSoup(response.text, 'html.parser')
        
        # Find the title tag
        title_tag = soup.find('title')
        
        if title_tag:
            # Get the text content of the title tag
            title = title_tag.get_text().strip()
            return title
        else:
            return "No title found"
            
    except requests.exceptions.RequestException as e:
        return f"Error fetching the URL: {e}"
    except Exception as e:
        return f"An error occurred: {e}"

def main():
    # Example URL to scrape
    url = "https://example.com"
    
    print(f"Scraping page title from {url}...")
    title = scrape_page_title(url)
    print(f"Title: {title}")

if __name__ == "__main__":
    main()
'''
    
    with open(filename, 'w', encoding='utf-8') as f:
        f.write(script_content)
    
    print(f"Created BeautifulSoup scraping script: {filename}")

if __name__ == "__main__":
    random_filename = generate_random_filename()
    create_beautifulsoup_script(random_filename)
    print(f"Successfully created {random_filename} with BeautifulSoup scraping functionality.")