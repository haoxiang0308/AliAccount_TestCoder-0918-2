from fastapi import FastAPI
import uuid

app = FastAPI()

@app.post("/data/")
async def receive_data():
    # Generate a random filename
    random_filename = f"data_{uuid.uuid4().hex}.py"
    
    # Example: Save some content to the file
    with open(random_filename, "w") as f:
        f.write("# This is a randomly named Python file\n")
        f.write("print('Hello from the randomly named file!')\n")
    
    return {"message": f"Data saved successfully to {random_filename}", "filename": random_filename}

if __name__ == "__main__":
    import uvicorn
    uvicorn.run(app, host="0.0.0.0", port=8000)