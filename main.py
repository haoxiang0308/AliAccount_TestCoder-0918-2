from fastapi import FastAPI
import uuid
import json
from pydantic import BaseModel

app = FastAPI()

class Item(BaseModel):
    name: str
    description: str = None

@app.post("/")
async def create_item(item: Item):
    # Generate a random filename
    random_filename = f"/workspace/data_{uuid.uuid4().hex}.json"
    
    # Save the item data to the file
    with open(random_filename, 'w') as f:
        json.dump(item.dict(), f)
    
    return {"filename": random_filename, "item": item.dict()}

if __name__ == "__main__":
    import uvicorn
    uvicorn.run(app, host="0.0.0.0", port=8000)