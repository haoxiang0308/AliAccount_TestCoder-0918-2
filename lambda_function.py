import json
import random
import string

def lambda_handler(event, context):
    # Generate a random success message
    random_suffix = ''.join(random.choices(string.ascii_letters + string.digits, k=6))
    message = f"Success! Random identifier: {random_suffix}"
    
    # Return the response
    return {
        'statusCode': 200,
        'body': json.dumps({
            'message': message,
            'status': 'success'
        })
    }