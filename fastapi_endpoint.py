from fastapi import FastAPI
from pydantic import BaseModel
import uuid
import os

app = FastAPI()

class Item(BaseModel):
    name: str
    description: str = None

@app.post("/items/")
async def create_item(item: Item):
    """
    A POST endpoint that accepts item data and returns a confirmation.
    """
    # Generate a random filename
    random_filename = f"item_{uuid.uuid4().hex}.json"
    
    # Save the item data to the randomly named file
    with open(random_filename, "w") as f:
        import json
        json.dump(item.dict(), f)
    
    return {
        "message": "Item received and saved",
        "item": item,
        "saved_to": random_filename
    }

if __name__ == "__main__":
    import uvicorn
    uvicorn.run(app, host="0.0.0.0", port=8000)