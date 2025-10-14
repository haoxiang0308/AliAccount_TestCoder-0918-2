from fastapi import FastAPI
from pydantic import BaseModel
from typing import Dict, Any
import uuid

app = FastAPI()

# Pydantic model for the request body
class Item(BaseModel):
    name: str
    description: str = None
    price: float
    tax: float = None

# POST endpoint
@app.post("/items/")
async def create_item(item: Item) -> Dict[str, Any]:
    """
    Accepts a POST request with JSON data.
    Expects an 'item' object with fields: name (str), description (str, optional), price (float), tax (float, optional).
    Returns the received item data along with a generated ID.
    """
    item_id = str(uuid.uuid4())
    return {
        "id": item_id,
        "name": item.name,
        "description": item.description,
        "price": item.price,
        "tax": item.tax
    }

if __name__ == "__main__":
    import uvicorn
    uvicorn.run(app, host="127.0.0.1", port=8000)