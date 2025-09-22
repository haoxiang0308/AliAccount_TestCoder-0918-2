import json
import random
import string

def lambda_handler(event, context):
    # Generate a random success message
    messages = [
        "Operation completed successfully!",
        "Success! Your request was processed.",
        "Task finished with no errors.",
        "Everything went better than expected!",
        "Success! You're awesome!",
        "Request handled successfully."
    ]
    
    # Return a response compatible with API Gateway
    return {
        'statusCode': 200,
        'body': json.dumps({
            'message': random.choice(messages),
            'success': True
        })
    }