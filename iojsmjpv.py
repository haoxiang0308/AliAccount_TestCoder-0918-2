#!/usr/bin/env python3
"""
A simple web scraper using BeautifulSoup to extract page titles.
"""

import requests
from bs4 import BeautifulSoup


def scrape_page_title(url):
    """
    Scrape the title of a webpage.

    Args:
        url (str): The URL of the webpage to scrape.

    Returns:
        str or None: The page title if found, otherwise None.
    """
    try:
        response = requests.get(url, timeout=10)
        response.raise_for_status()
        soup = BeautifulSoup(response.text, 'html.parser')
        title_tag = soup.find('title')
        if title_tag:
            return title_tag.get_text(strip=True)
        return None
    except requests.RequestException as e:
        print(f"Error fetching {url}: {e}")
        return None


def main():
    """Main function to demonstrate scraping page titles."""
    urls = [
        "https://example.com",
        "https://www.python.org",
        "https://httpbin.org/html",
    ]

    for url in urls:
        title = scrape_page_title(url)
        if title:
            print(f"URL: {url}")
            print(f"Title: {title}")
            print("-" * 40)
        else:
            print(f"Could not retrieve title for: {url}")


if __name__ == "__main__":
    main()
