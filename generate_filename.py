import secrets
import string

# Generate a random filename
alphabet = string.ascii_letters + string.digits
random_name = ''.join(secrets.choice(alphabet) for _ in range(10))
filename = f"{random_name}.py"

print(filename)