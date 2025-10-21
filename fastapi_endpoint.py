from fastapi import FastAPI
import uuid
import os
import json

app = FastAPI()

@app.post("/data")
async def receive_post_data(data: dict):
    """
    Accepts a POST request with JSON data and saves it to a file with a random name
    """
    # Generate a random filename
    random_filename = f"post_data_{uuid.uuid4().hex}.json"
    
    # Save the received data to the randomly named file
    with open(random_filename, 'w') as f:
        json.dump(data, f)
    
    return {
        "message": "Data received and saved successfully",
        "filename": random_filename,
        "received_data": data
    }

if __name__ == "__main__":
    import uvicorn
    uvicorn.run(app, host="0.0.0.0", port=8000)