from fastapi import FastAPI
import uuid

app = FastAPI()

@app.post("/data/")
async def receive_post():
    # Generate a random filename
    random_filename = f"endpoint_{uuid.uuid4().hex}.py"
    
    # Example endpoint content
    endpoint_content = '''from fastapi import FastAPI

app = FastAPI()

@app.post("/data/")
async def handle_post_request():
    return {"message": "Data received successfully!"}
'''
    
    # Write the content to the randomly named file
    with open(random_filename, 'w') as f:
        f.write(endpoint_content)
    
    return {"filename": random_filename, "message": "Endpoint saved to a randomly named .py file"}

if __name__ == "__main__":
    import uvicorn
    uvicorn.run(app, host="0.0.0.0", port=8000)