import requests
from bs4 import BeautifulSoup
import random
import string

def scrape_page_titles(urls):
    """
    Scrapes page titles from a list of URLs
    
    Args:
        urls (list): List of URLs to scrape titles from
    
    Returns:
        list: List of tuples containing (URL, title)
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
            
            # Find the title tag
            title_tag = soup.find('title')
            title = title_tag.get_text().strip() if title_tag else "No title found"
            
            results.append((url, title))
            
        except requests.RequestException as e:
            print(f"Error fetching {url}: {e}")
            results.append((url, f"Error: {e}"))
        except Exception as e:
            print(f"Error parsing {url}: {e}")
            results.append((url, f"Error: {e}"))
    
    return results

def main():
    # Example URLs to scrape
    urls = [
        'https://httpbin.org/html',  # Test page with HTML
        'https://example.com',
        'https://httpbin.org/json'   # This will likely not have a title
    ]
    
    print("Scraping page titles...")
    titles = scrape_page_titles(urls)
    
    print("\nResults:")
    for url, title in titles:
        print(f"URL: {url}")
        print(f"Title: {title}\n")
    
    # Optionally save results to a file
    with open('scraped_titles.txt', 'w', encoding='utf-8') as f:
        for url, title in titles:
            f.write(f"URL: {url}\nTitle: {title}\n\n")
    
    print("Results saved to scraped_titles.txt")

if __name__ == "__main__":
    main()