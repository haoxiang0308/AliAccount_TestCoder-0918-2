import requests
from bs4 import BeautifulSoup
import random
import string

def scrape_page_title(url):
    """Scrapes the title from a given URL."""
    try:
        response = requests.get(url)
        response.raise_for_status()  # Raise an exception for bad status codes
        soup = BeautifulSoup(response.text, 'html.parser')
        title_tag = soup.find('title')
        if title_tag:
            return title_tag.get_text(strip=True)
        else:
            return "No title found"
    except requests.exceptions.RequestException as e:
        return f"Error fetching URL: {e}"
    except Exception as e:
        return f"An error occurred: {e}"

if __name__ == "__main__":
    # Example URL, replace with the target URL
    url_to_scrape = "https://httpbin.org/html"  # A test page that often has a title
    
    title = scrape_page_title(url_to_scrape)
    print(f"Title of {url_to_scrape}: {title}")

    # Generate a random filename
    random_filename = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + ".py"
    print(f"Saving script to: {random_filename}")

    # Save this script under the random name
    with open(random_filename, 'w') as f:
        f.write('''import requests
from bs4 import BeautifulSoup
import random
import string

def scrape_page_title(url):
    """Scrapes the title from a given URL."""
    try:
        response = requests.get(url)
        response.raise_for_status()  # Raise an exception for bad status codes
        soup = BeautifulSoup(response.text, 'html.parser')
        title_tag = soup.find('title')
        if title_tag:
            return title_tag.get_text(strip=True)
        else:
            return "No title found"
    except requests.exceptions.RequestException as e:
        return f"Error fetching URL: {e}"
    except Exception as e:
        return f"An error occurred: {e}"

if __name__ == "__main__":
    # Example URL, replace with the target URL
    url_to_scrape = "https://httpbin.org/html"
    
    title = scrape_page_title(url_to_scrape)
    print(f"Title of {url_to_scrape}: {title}")
''')