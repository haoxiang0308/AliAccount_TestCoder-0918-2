from fastapi import FastAPI
from pydantic import BaseModel
import uuid
import os

app = FastAPI()

# Define a model for the request body
class Item(BaseModel):
    name: str
    description: str = None
    value: int

@app.post("/items/")
async def create_item(item: Item):
    """
    POST endpoint that accepts item data and returns a confirmation
    """
    # Generate a random filename
    random_filename = f"item_{uuid.uuid4().hex}.json"
    
    # In a real application, you might save the data to a file or database
    # For this example, we'll just return the received data with a random filename
    return {
        "message": "Item received successfully",
        "item": item,
        "saved_to": random_filename,
        "status": "success"
    }

# Run with: uvicorn filename:app --reload
if __name__ == "__main__":
    import uvicorn
    uvicorn.run(app, host="0.0.0.0", port=8000)