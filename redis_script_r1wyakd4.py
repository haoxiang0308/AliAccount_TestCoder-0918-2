import redis
import random
import string

def set_redis_key_value():
    """
    Connects to Redis and sets a random key-value pair
    """
    try:
        # Connect to Redis (assuming default localhost:6379)
        r = redis.Redis(host='localhost', port=6379, db=0, decode_responses=True)
        
        # Generate a random key and value
        random_key = 'key_' + ''.join(random.choices(string.ascii_letters + string.digits, k=10))
        random_value = 'value_' + ''.join(random.choices(string.ascii_letters + string.digits, k=10))
        
        # Set the key-value pair in Redis
        r.set(random_key, random_value)
        
        print(f"Successfully set key '{random_key}' with value '{random_value}' in Redis")
        
        # Verify by getting the value back
        retrieved_value = r.get(random_key)
        print(f"Retrieved value for key '{random_key}': {retrieved_value}")
        
        return True
        
    except Exception as e:
        print(f"Error connecting to Redis or setting key-value: {e}")
        return False

if __name__ == "__main__":
    set_redis_key_value()