import requests
from bs4 import BeautifulSoup
import random
import string
import os
import shutil

# Add headers to mimic a regular browser
HEADERS = {
    'User-Agent': 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/91.0.4472.124 Safari/537.36'
}

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_chars = ''.join(random.choices(string.ascii_letters + string.digits, k=10))
    return f"scraper_{random_chars}.py"

def scrape_page_title(url):
    """Scrape and return the title of a webpage"""
    try:
        response = requests.get(url, headers=HEADERS)
        response.raise_for_status()
        
        soup = BeautifulSoup(response.content, 'html.parser')
        title_tag = soup.find('title')
        
        if title_tag:
            return title_tag.get_text().strip()
        else:
            return "No title found"
    except Exception as e:
        return f"Error scraping {url}: {str(e)}"

def save_with_random_name():
    """Save a copy of this script with a random filename"""
    random_name = generate_random_filename()
    # Get the current script's path
    current_file = os.path.abspath(__file__)
    # Create path for new file in the same directory
    new_file_path = os.path.join(os.path.dirname(current_file), random_name)
    # Copy the current script to the new filename
    shutil.copy(current_file, new_file_path)
    return random_name

def main():
    # Example URLs to scrape
    urls = [
        "https://www.python.org",
        "https://www.github.com",
        "https://www.wikipedia.org"
    ]
    
    print("Scraping page titles:")
    print("-" * 40)
    
    for url in urls:
        title = scrape_page_title(url)
        print(f"{url}: {title}")

if __name__ == "__main__":
    # Save a copy of this script with a random name
    random_filename = save_with_random_name()
    print(f"Saved a copy of this script as: {random_filename}")
    
    main()