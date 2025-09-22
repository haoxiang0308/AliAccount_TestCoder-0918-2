#!/usr/bin/env python3
"""
Script to scrape page titles from a list of URLs using BeautifulSoup
"""

import requests
from bs4 import BeautifulSoup
from urllib.parse import urljoin, urlparse
import sys
import time
import random

def scrape_page_title(url):
    """
    Scrape the title of a webpage given its URL.
    
    Args:
        url (str): The URL of the webpage
        
    Returns:
        str: The title of the webpage or an error message
    """
    try:
        # Add headers to mimic a real browser request
        headers = {
            'User-Agent': 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/91.0.4472.124 Safari/537.36',
            'Accept': 'text/html,application/xhtml+xml,application/xml;q=0.9,image/webp,*/*;q=0.8',
            'Accept-Language': 'en-US,en;q=0.5',
            'Accept-Encoding': 'gzip, deflate',
            'Connection': 'keep-alive',
        }
        
        # Send GET request to the URL with a random delay to be respectful
        time.sleep(random.uniform(0.5, 2.0))
        response = requests.get(url, headers=headers, timeout=10)
        response.raise_for_status()  # Raise an exception for bad status codes
        
        # Parse the HTML content
        soup = BeautifulSoup(response.content, 'html.parser')
        
        # Extract the title
        title_tag = soup.find('title')
        if title_tag:
            return title_tag.get_text().strip()
        else:
            return "No title found"
            
    except requests.exceptions.RequestException as e:
        return f"Error fetching URL: {e}"
    except Exception as e:
        return f"Error parsing page: {e}"

def read_urls_from_file(filename):
    """
    Read URLs from a text file, one URL per line.
    
    Args:
        filename (str): Path to the file containing URLs
        
    Returns:
        list: List of URLs
    """
    try:
        with open(filename, 'r') as f:
            urls = [line.strip() for line in f if line.strip()]
        return urls
    except FileNotFoundError:
        print(f"File {filename} not found. Using default URLs.")
        return None
    except Exception as e:
        print(f"Error reading file: {e}. Using default URLs.")
        return None

def main():
    # Check if a file with URLs was provided as command line argument
    urls = None
    if len(sys.argv) > 1:
        urls = read_urls_from_file(sys.argv[1])
    
    # If no file or file reading failed, use default URLs
    if not urls:
        urls = [
            "https://www.python.org",
            "https://www.github.com",
            "https://httpbin.org/html",  # A test site that should work
            "https://www.wikipedia.org"
        ]
    
    print("Scraping page titles...")
    print("-" * 50)
    
    for url in urls:
        title = scrape_page_title(url)
        print(f"URL: {url}")
        print(f"Title: {title}")
        print("-" * 50)

if __name__ == "__main__":
    main()