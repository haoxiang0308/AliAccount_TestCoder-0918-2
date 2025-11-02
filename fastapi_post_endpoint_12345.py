from fastapi import FastAPI, HTTPException
from pydantic import BaseModel
from typing import Optional
import uuid

app = FastAPI()

# Define a request model
class PostRequest(BaseModel):
    name: str
    email: str
    message: Optional[str] = None

# Define a response model
class PostResponse(BaseModel):
    id: str
    name: str
    email: str
    message: Optional[str] = None
    status: str = "received"

@app.post("/data", response_model=PostResponse)
async def create_item(request: PostRequest):
    """
    Accepts a POST request with name, email, and optional message
    Returns a response with a unique ID and confirmation
    """
    # Generate a unique ID for the request
    unique_id = str(uuid.uuid4())
    
    # Process the data (in this example, just return it back)
    response_data = PostResponse(
        id=unique_id,
        name=request.name,
        email=request.email,
        message=request.message
    )
    
    return response_data

@app.get("/")
async def root():
    return {"message": "FastAPI POST endpoint is running!"}

if __name__ == "__main__":
    import uvicorn
    uvicorn.run(app, host="0.0.0.0", port=8000)