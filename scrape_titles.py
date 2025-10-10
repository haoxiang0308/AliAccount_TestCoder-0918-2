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
            return title_tag.get_text().strip()
        else:
            return "No Title Found"
    except requests.RequestException as e:
        print(f"Error fetching {url}: {e}")
        return None

def generate_random_filename(extension=".py"):
    """Generates a random filename."""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}{extension}"

if __name__ == "__main__":
    # Example URL, replace with the target URL
    target_url = "https://httpbin.org/html"  # A test page that usually has a title

    title = scrape_page_title(target_url)

    if title:
        # Generate a random filename
        random_filename = generate_random_filename()

        # Write the title to the random file
        with open(random_filename, 'w') as f:
            f.write(f"Page Title: {title}\n")

        print(f"Scraped title saved to {random_filename}")
    else:
        print("Failed to scrape title.")