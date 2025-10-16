from fastapi import FastAPI
import uuid
import os

app = FastAPI()

@app.post("/data")
async def receive_post_data(data: dict):
    """
    Accepts a POST request with JSON data and saves it to a randomly named .py file
    """
    # Generate a random filename
    random_filename = f"random_endpoint_{uuid.uuid4().hex[:8]}.py"
    
    # Create the file with some basic content based on the received data
    file_content = f'''\"\"\"
This is a randomly generated Python file
Generated at: {os.popen("date").read().strip()}
\"\"\"

# Received data:
received_data = {data}

def process_data():
    print("Processing received data:", received_data)
    # Add your processing logic here
    
if __name__ == "__main__":
    process_data()
'''
    
    # Write the content to the randomly named file
    with open(random_filename, "w") as f:
        f.write(file_content)
    
    return {
        "message": f"POST request received and saved to {random_filename}",
        "filename": random_filename,
        "data_received": data
    }

if __name__ == "__main__":
    import uvicorn
    uvicorn.run(app, host="0.0.0.0", port=8000)