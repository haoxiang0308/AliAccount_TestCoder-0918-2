#!/usr/bin/env python3
"""
Web Scraper for Page Titles
This script scrapes page titles from a given URL using BeautifulSoup.
"""
import requests
from bs4 import BeautifulSoup
import sys


def scrape_page_titles(url):
    """
    Scrape page titles from a given URL
    
    Args:
        url (str): The URL to scrape titles from
    
    Returns:
        list: A list of page titles found on the page
    """
    try:
        # Send GET request to the URL
        headers = {
            'User-Agent': 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/91.0.4472.124 Safari/537.36'
        }
        response = requests.get(url, headers=headers)
        response.raise_for_status()  # Raise an exception for bad status codes
        
        # Parse the HTML content
        soup = BeautifulSoup(response.content, 'html.parser')
        
        # Find all page titles (title tags)
        titles = []
        title_tags = soup.find_all('title')
        
        for title_tag in title_tags:
            if title_tag.get_text().strip():
                titles.append(title_tag.get_text().strip())
        
        # Also find h1, h2, h3 tags as they often contain important titles
        heading_tags = soup.find_all(['h1', 'h2', 'h3'])
        for heading in heading_tags:
            if heading.get_text().strip():
                titles.append(heading.get_text().strip())
        
        return titles
    
    except requests.exceptions.RequestException as e:
        print(f"Error fetching the URL: {e}")
        return []
    except Exception as e:
        print(f"An error occurred: {e}")
        return []


def main():
    # Example URL - you can change this to any URL you want to scrape
    url = input("Enter the URL to scrape page titles from (or press Enter for example.com): ").strip()
    
    if not url:
        url = "https://example.com"
    
    print(f"Scraping page titles from: {url}")
    titles = scrape_page_titles(url)
    
    if titles:
        print(f"\nFound {len(titles)} title(s):")
        for i, title in enumerate(titles, 1):
            print(f"{i}. {title}")
    else:
        print("No titles found or an error occurred.")


if __name__ == "__main__":
    main()