import requests
from bs4 import BeautifulSoup
import random
import string

def scrape_page_titles(urls):
    """
    Scrape page titles from a list of URLs
    """
    titles = []
    
    for url in urls:
        try:
            # Add protocol if missing
            if not url.startswith(('http://', 'https://')):
                url = 'https://' + url
            
            response = requests.get(url)
            response.raise_for_status()  # Raise an exception for bad status codes
            
            soup = BeautifulSoup(response.text, 'html.parser')
            title_tag = soup.find('title')
            
            if title_tag:
                title = title_tag.get_text().strip()
                titles.append({'url': url, 'title': title})
            else:
                titles.append({'url': url, 'title': 'No title found'})
                
        except requests.RequestException as e:
            print(f"Error fetching {url}: {e}")
            titles.append({'url': url, 'title': f'Error: {e}'})
        except Exception as e:
            print(f"Error parsing {url}: {e}")
            titles.append({'url': url, 'title': f'Error: {e}'})
    
    return titles

def generate_random_filename(extension='.py'):
    """
    Generate a random filename with the given extension
    """
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=8))
    return f"{random_string}{extension}"

def save_titles_to_file(titles, filename='scraped_titles.txt'):
    """
    Save the scraped titles to a text file
    """
    with open(filename, 'w', encoding='utf-8') as f:
        for item in titles:
            f.write(f"URL: {item['url']}\n")
            f.write(f"Title: {item['title']}\n")
            f.write("-" * 50 + "\n")

if __name__ == "__main__":
    # Example URLs to scrape
    urls = [
        'https://example.com',
        'https://httpbin.org/html',
        'github.com'
    ]
    
    print("Scraping page titles...")
    titles = scrape_page_titles(urls)
    
    for item in titles:
        print(f"URL: {item['url']}")
        print(f"Title: {item['title']}")
        print("-" * 50)
    
    # Save titles to a file
    save_titles_to_file(titles, 'scraped_titles.txt')
    
    # Generate a random Python filename
    random_py_filename = generate_random_filename('.py')
    print(f"Random Python filename generated: {random_py_filename}")