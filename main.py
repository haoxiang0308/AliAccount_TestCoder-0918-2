from fastapi import FastAPI
import uuid

app = FastAPI()

@app.post("/")
def create_item():
    random_name = str(uuid.uuid4()) + ".py"
    with open(random_name, "w") as f:
        f.write("# This is a randomly named Python file.\n")
    return {"random_filename": random_name}

if __name__ == "__main__":
    import uvicorn
    uvicorn.run(app, host="0.0.0.0", port=8000)