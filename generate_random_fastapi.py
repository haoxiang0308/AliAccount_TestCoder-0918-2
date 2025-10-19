import os
import random
import string
from fastapi import FastAPI
from pydantic import BaseModel
from typing import Optional
import uuid

def generate_random_filename():
    """Generate a random Python filename."""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def get_fastapi_code():
    """Return the FastAPI endpoint code as a string."""
    return '''from fastapi import FastAPI
from pydantic import BaseModel
from typing import Optional
import uuid

app = FastAPI()

class Item(BaseModel):
    name: str
    description: Optional[str] = None
    price: float
    tax: Optional[float] = None

@app.post("/items/")
async def create_item(item: Item):
    """
    Create a new item with the provided details.
    This endpoint accepts a POST request with JSON data containing:
    - name (str): The name of the item
    - description (str, optional): A description of the item
    - price (float): The price of the item
    - tax (float, optional): Any tax associated with the item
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
    uvicorn.run(app, host="0.0.0.0", port=8000)
'''

# Generate a random filename
random_filename = generate_random_filename()
file_path = os.path.join('/workspace', random_filename)

# Write the FastAPI code to the randomly named file
with open(file_path, 'w') as f:
    f.write(get_fastapi_code())

print(f"FastAPI endpoint saved to: {file_path}")