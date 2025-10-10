import json
import random
import string

def generate_mock_data():
    """Generates a mock JSON object representing API response data."""
    data = {
        "status": "success",
        "data": {
            "id": random.randint(1, 1000),
            "name": "".join(random.choices(string.ascii_letters, k=10)),
            "email": f"{''.join(random.choices(string.ascii_lowercase, k=5))}@example.com",
            "active": random.choice([True, False]),
            "metadata": {
                "created_at": f"2023-{'{:02d}'.format(random.randint(1,12))}-{'{:02d}'.format(random.randint(1,28))}T00:00:00Z",
                "last_login": f"2024-{'{:02d}'.format(random.randint(1,12))}-{'{:02d}'.format(random.randint(1,28))}T00:00:00Z" if random.choice([True, False]) else None
            }
        }
    }
    return data

def save_to_random_file(data):
    """Saves the given data to a randomly named JSON file."""
    filename = f"mock_data_{''.join(random.choices(string.ascii_lowercase + string.digits, k=8))}.json"
    with open(filename, 'w', encoding='utf-8') as f:
        json.dump(data, f, indent=2, ensure_ascii=False)
    print(f"Data saved to {filename}")
    return filename

if __name__ == "__main__":
    mock_data = generate_mock_data()
    save_to_random_file(mock_data)