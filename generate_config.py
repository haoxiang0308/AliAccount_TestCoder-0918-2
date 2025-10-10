import toml
import random
import string

# Define the configuration data
config_data = {
    "app_name": "MyAwesomeApp",
    "version": "1.0.0",
    "debug": True,
    "server": {
        "host": "localhost",
        "port": 8080,
        "ssl_enabled": False
    },
    "database": {
        "url": "sqlite:///app.db",
        "timeout": 30
    },
    "features": ["login", "file_upload", "notifications"]
}

# Generate a random filename
random_filename = "config_" + "".join(random.choices(string.ascii_lowercase + string.digits, k=8)) + ".toml"

# Write the configuration to the file
with open(random_filename, 'w') as f:
    toml.dump(config_data, f)

print(f"Configuration saved to {random_filename}")