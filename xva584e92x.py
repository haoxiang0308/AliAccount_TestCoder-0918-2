#!/usr/bin/env python3
"""
A Python script that uses the Requests library to call a REST API
"""

import requests
import json
import sys


def fetch_posts():
    """Fetch posts from JSONPlaceholder API"""
    url = "https://jsonplaceholder.typicode.com/posts"
    
    try:
        response = requests.get(url)
        response.raise_for_status()  # Raises an HTTPError for bad responses
        
        # Parse JSON response
        posts = response.json()
        
        # Display first 5 posts
        print(f"Successfully fetched {len(posts)} posts. Showing first 5:")
        for post in posts[:5]:
            print(f"- Title: {post['title']}")
            
        # Save to file
        with open('api_response.json', 'w') as f:
            json.dump(posts, f, indent=2)
        print("\nFull response saved to api_response.json")
        
        return posts
        
    except requests.exceptions.RequestException as e:
        print(f"Error fetching data: {e}")
        sys.exit(1)


def fetch_user(user_id):
    """Fetch a specific user from JSONPlaceholder API"""
    url = f"https://jsonplaceholder.typicode.com/users/{user_id}"
    
    try:
        response = requests.get(url)
        response.raise_for_status()
        
        user = response.json()
        print(f"\nUser {user_id} details:")
        print(f"Name: {user['name']}")
        print(f"Email: {user['email']}")
        print(f"Company: {user['company']['name']}")
        
        return user
        
    except requests.exceptions.RequestException as e:
        print(f"Error fetching user data: {e}")
        return None


def main():
    """Main function"""
    print("REST API Client using Python Requests")
    print("=" * 35)
    
    # Fetch posts
    posts = fetch_posts()
    
    # Fetch first user (based on first post)
    if posts:
        user_id = posts[0]['userId']
        fetch_user(user_id)


if __name__ == "__main__":
    main()