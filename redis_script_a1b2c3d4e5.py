#!/usr/bin/env python3
"""
A simple script to set a key-value pair in Redis.
"""

import redis
import random
import string

def generate_random_key():
    """Generate a random key for demonstration."""
    return ''.join(random.choices(string.ascii_letters + string.digits, k=10))

def generate_random_value():
    """Generate a random value for demonstration."""
    return ''.join(random.choices(string.ascii_letters + string.digits, k=20))

def main():
    # Connect to Redis (assuming it's running on localhost:6379)
    try:
        r = redis.Redis(host='localhost', port=6379, db=0, decode_responses=True)
        # Test the connection
        r.ping()
        print("Connected to Redis successfully!")
    except redis.ConnectionError:
        print("Error: Could not connect to Redis. Please ensure Redis is running.")
        return

    # Generate a random key-value pair
    key = generate_random_key()
    value = generate_random_value()
    
    # Set the key-value pair in Redis
    r.set(key, value)
    print(f"Set key '{key}' with value '{value}'")
    
    # Verify by getting the value back
    retrieved_value = r.get(key)
    print(f"Retrieved value for key '{key}': {retrieved_value}")
    
    # Show all keys in the database (for demonstration)
    all_keys = r.keys('*')
    print(f"All keys in database: {all_keys}")

if __name__ == "__main__":
    main()