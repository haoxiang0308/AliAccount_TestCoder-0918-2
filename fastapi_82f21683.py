from fastapi import FastAPI, HTTPException
from pydantic import BaseModel
import json
import os

app = FastAPI()

# Model for our POST request data
class Item(BaseModel):
    name: str
    description: str
    price: float
    tax: float = None

# Simple in-memory storage
items_db = []

@app.post("/items/")
async def create_item(item: Item):
    """Endpoint to create a new item"""
    item_dict = item.dict()
    if item.tax:
        price_with_tax = item.price + item.tax
        item_dict.update({"price_with_tax": price_with_tax})
    
    items_db.append(item_dict)
    return {"id": len(items_db) - 1, "item": item_dict}

@app.get("/items/{item_id}")
async def get_item(item_id: int):
    """Endpoint to retrieve an item by ID"""
    if item_id >= len(items_db) or item_id < 0:
        raise HTTPException(status_code=404, detail="Item not found")
    return {"item": items_db[item_id]}

@app.get("/")
async def root():
    """Root endpoint"""
    return {"message": "Welcome to the FastAPI POST endpoint example"}

if __name__ == "__main__":
    import uvicorn
    uvicorn.run(app, host="0.0.0.0", port=8000)