import redis

def set_redis_key():
    try:
        # Connect to Redis (default host is localhost, port 6379)
        r = redis.Redis(host='localhost', port=6379, db=0, decode_responses=True)
        
        # Set a key-value pair
        key = 'my_key'
        value = 'my_value'
        r.set(key, value)
        
        print(f'Successfully set {key} = {value} in Redis')
        
        # Verify the value was set
        retrieved_value = r.get(key)
        print(f'Retrieved value: {retrieved_value}')
        
    except Exception as e:
        print(f'Error connecting to Redis: {e}')
        print('Make sure Redis server is running on localhost:6379')

if __name__ == '__main__':
    set_redis_key()
