from fastapi import FastAPI
import uuid

app = FastAPI()

@app.post("/")
def create_item():
    random_name = str(uuid.uuid4())
    file_name = f"{random_name}.py"
    with open(file_name, 'w') as f:
        f.write("# This is a randomly named Python file.\n")
    return {"file_created": file_name}

if __name__ == "__main__":
    import uvicorn
    uvicorn.run(app, host="0.0.0.0", port=8000)