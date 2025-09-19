#!/usr/bin/env python3
"""
Script to scrape page titles from a list of URLs using BeautifulSoup
"""

import requests
from bs4 import BeautifulSoup
import random
import string

def generate_random_filename(length=8):
    """Generate a random filename with .txt extension"""
    chars = string.ascii_lowercase + string.digits
    random_name = ''.join(random.choice(chars) for _ in range(length))
    return f"{random_name}.txt"

def scrape_page_title(url):
    """Scrape the title of a webpage"""
    try:
        # Add headers to mimic a real browser request
        headers = {
            'User-Agent': 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/91.0.4472.124 Safari/537.36'
        }
        
        response = requests.get(url, headers=headers, timeout=10)
        response.raise_for_status()  # Raise an exception for bad status codes
        
        soup = BeautifulSoup(response.content, 'html.parser')
        title_tag = soup.find('title')
        
        if title_tag:
            return title_tag.get_text().strip()
        else:
            return "No title found"
    except Exception as e:
        return f"Error scraping {url}: {str(e)}"

def main():
    # List of example URLs to scrape
    urls = [
        "https://httpbin.org/html",
        "https://example.com",
        "https://httpbin.org/json",
        "https://www.python.org"
    ]
    
    # Generate a random filename for output
    output_file = generate_random_filename()
    
    print(f"Scraping titles and saving to {output_file}...")
    
    with open(output_file, 'w', encoding='utf-8') as f:
        for url in urls:
            title = scrape_page_title(url)
            f.write(f"URL: {url}\nTitle: {title}\n\n")
            print(f"URL: {url}\nTitle: {title}\n")
    
    print(f"Results saved to {output_file}")

if __name__ == "__main__":
    main()