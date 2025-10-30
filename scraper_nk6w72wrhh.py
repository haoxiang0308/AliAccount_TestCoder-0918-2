#!/usr/bin/env python3
"""
Web Scraper for Page Titles
This script scrapes page titles from URLs using BeautifulSoup.
"""

import requests
from bs4 import BeautifulSoup
import random
import string

def scrape_page_titles(urls):
    """
    Scrape page titles from a list of URLs
    
    Args:
        urls (list): List of URLs to scrape titles from
    
    Returns:
        list: List of tuples containing (url, title)
    """
    results = []
    
    for url in urls:
        try:
            # Add protocol if missing
            if not url.startswith(('http://', 'https://')):
                url = 'https://' + url
            
            response = requests.get(url, timeout=10)
            response.raise_for_status()  # Raise an exception for bad status codes
            
            soup = BeautifulSoup(response.content, 'html.parser')
            title_tag = soup.find('title')
            
            if title_tag:
                title = title_tag.get_text().strip()
            else:
                title = "No title found"
                
            results.append((url, title))
            print(f"Title for {url}: {title}")
            
        except requests.exceptions.RequestException as e:
            print(f"Error fetching {url}: {e}")
            results.append((url, f"Error: {e}"))
        except Exception as e:
            print(f"Unexpected error scraping {url}: {e}")
            results.append((url, f"Error: {e}"))
    
    return results

def generate_random_filename():
    """Generate a random Python filename"""
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=8))
    return f"scraper_{random_string}.py"

def main():
    # Example URLs to scrape
    urls = [
        'https://example.com',
        'https://httpbin.org/html',
        'github.com'
    ]
    
    print("Starting to scrape page titles...")
    results = scrape_page_titles(urls)
    
    print("\nScraping completed. Results:")
    for url, title in results:
        print(f"- {url}: {title}")

if __name__ == "__main__":
    main()