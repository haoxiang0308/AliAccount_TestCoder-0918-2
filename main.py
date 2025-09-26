from fastapi import FastAPI
import uuid
import os

app = FastAPI()

@app.post("/data/")
async def receive_data(data: dict):
    # Generate a random filename
    random_filename = f"endpoint_data_{uuid.uuid4().hex}.py"
    
    # Define the path (optional: you can specify a subdirectory)
    filepath = os.path.join("/workspace", random_filename)
    
    # Save the received data to the file (as a Python dictionary for this example)
    with open(filepath, 'w') as f:
        f.write(f"data = {repr(data)}\n")
    
    return {"message": "Data received and saved", "filename": random_filename}

if __name__ == "__main__":
    import uvicorn
    uvicorn.run(app, host="0.0.0.0", port=8000)