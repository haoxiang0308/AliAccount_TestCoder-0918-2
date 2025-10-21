def lambda_handler(event, context):
    """
    AWS Lambda function that returns a success message.
    
    Parameters:
    event (dict): The event object passed to the Lambda function.
    context (object): The context object passed to the Lambda function.
    
    Returns:
    dict: A response object containing a success message.
    """
    # Create a success response
    response = {
        'statusCode': 200,
        'body': {
            'message': 'Success! The Lambda function executed successfully.',
            'status': 'OK'
        }
    }
    
    return response


# Example of how the function might be called (for testing purposes)
if __name__ == "__main__":
    # Mock event and context for local testing
    mock_event = {}
    mock_context = type('Context', (), {'aws_request_id': 'test-id'})()
    
    result = lambda_handler(mock_event, mock_context)
    print(result)