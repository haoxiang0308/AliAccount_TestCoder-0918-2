import requests
from bs4 import BeautifulSoup
import random
import string

def scrape_page_title(url):
    """
    Scrapes the title from a given URL.

    Args:
        url (str): The URL of the page to scrape.

    Returns:
        str: The title of the page, or an error message.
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
    except Exception as e:
        return f"An error occurred: {e}"

def generate_random_filename(extension=".py"):
    """Generates a random filename with the given extension."""
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=8))
    return f"{random_string}{extension}"

if __name__ == "__main__":
    # Example URL, replace with the target URL
    target_url = "https://httpbin.org/html"  # A test page that usually has a title

    title = scrape_page_title(target_url)

    # Generate a random filename for the script itself
    script_content = f'''import requests
from bs4 import BeautifulSoup

def scrape_page_title(url):
    """
    Scrapes the title from a given URL.

    Args:
        url (str): The URL of the page to scrape.

    Returns:
        str: The title of the page, or an error message.
    """
    try:
        response = requests.get(url)
        response.raise_for_status()
        soup = BeautifulSoup(response.text, 'html.parser')
        title_tag = soup.find('title')
        if title_tag:
            return title_tag.get_text(strip=True)
        else:
            return "Title tag not found"
    except requests.exceptions.RequestException as e:
        return f"Error fetching URL: {{e}}"
    except Exception as e:
        return f"An error occurred: {{e}}"

if __name__ == "__main__":
    url = "{target_url}"
    title = scrape_page_title(url)
    print(f"Title of the page: {{title}}")
'''

    random_filename = generate_random_filename(".py")

    with open(random_filename, 'w', encoding='utf-8') as f:
        f.write(script_content)

    print(f"Scraped title: {title}")
    print(f"Script saved to: {random_filename}")
