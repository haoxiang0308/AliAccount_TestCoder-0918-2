#!/usr/bin/env python3
"""
A simple web scraper to extract and save page titles.
"""

import requests
from bs4 import BeautifulSoup
import sys


def scrape_page_title(url: str) -> str:
    """
    Scrapes the title tag from a given URL.

    Args:
        url: The URL of the page to scrape.

    Returns:
        The text content of the <title> tag, or an error message.
    """
    try:
        response = requests.get(url)
        response.raise_for_status()  # Raise an exception for bad status codes (4xx or 5xx)
        soup = BeautifulSoup(response.text, 'html.parser')
        title_tag = soup.find('title')
        if title_tag:
            return title_tag.get_text(strip=True)
        else:
            return f"No <title> tag found on {url}"
    except requests.exceptions.RequestException as e:
        return f"Error fetching {url}: {e}"
    except Exception as e:
        return f"An unexpected error occurred while scraping {url}: {e}"


def main():
    """
    Main function to run the scraper.
    """
    if len(sys.argv) != 2:
        print("Usage: python scrape_titles.py <URL>")
        sys.exit(1)

    url = sys.argv[1]
    title = scrape_page_title(url)
    print(f"Title of {url}: {title}")


if __name__ == "__main__":
    main()