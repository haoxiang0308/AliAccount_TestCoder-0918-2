"""
A simple web scraper to extract and print the titles of web pages.
"""
import requests
from bs4 import BeautifulSoup

def get_page_title(url):
    """
    Fetches the title of a web page.

    Args:
        url (str): The URL of the web page.

    Returns:
        str: The title of the web page, or an error message.
    """
    try:
        response = requests.get(url)
        response.raise_for_status()  # Raise an exception for bad status codes
        soup = BeautifulSoup(response.text, 'html.parser')
        title_tag = soup.find('title')
        if title_tag:
            return title_tag.get_text(strip=True)
        else:
            return "Title tag not found"
    except requests.exceptions.RequestException as e:
        return f"Error fetching URL: {e}"

if __name__ == "__main__":
    # Example usage
    urls = [
        "https://httpbin.org/html",  # A test page with HTML content
        "https://example.com"
    ]

    for url in urls:
        title = get_page_title(url)
        print(f"URL: {url}\nTitle: {title}\n")
