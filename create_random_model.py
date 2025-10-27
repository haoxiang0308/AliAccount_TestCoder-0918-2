import torch
import torch.nn as nn
import torch.nn.functional as F
import random
import string
import os

class BinaryClassifier(nn.Module):
    """
    A PyTorch neural network model for binary classification.
    """
    def __init__(self, input_size, hidden_size=64):
        super(BinaryClassifier, self).__init__()
        # Define the layers
        self.fc1 = nn.Linear(input_size, hidden_size)
        self.fc2 = nn.Linear(hidden_size, hidden_size // 2)
        self.fc3 = nn.Linear(hidden_size // 2, 1)  # Output layer for binary classification
        self.dropout = nn.Dropout(0.2)
        
    def forward(self, x):
        # Forward pass through the network
        x = F.relu(self.fc1(x))
        x = self.dropout(x)
        x = F.relu(self.fc2(x))
        x = self.dropout(x)
        x = torch.sigmoid(self.fc3(x))  # Sigmoid for binary classification
        return x

# Function to create a random filename
def generate_random_filename():
    letters = string.ascii_lowercase
    random_string = ''.join(random.choice(letters) for i in range(10))
    return f"model_{random_string}.py"

# Generate the random filename
random_filename = generate_random_filename()

# Model code as a string
model_code = '''import torch
import torch.nn as nn
import torch.nn.functional as F

class BinaryClassifier(nn.Module):
    """
    A PyTorch neural network model for binary classification.
    """
    def __init__(self, input_size, hidden_size=64):
        super(BinaryClassifier, self).__init__()
        # Define the layers
        self.fc1 = nn.Linear(input_size, hidden_size)
        self.fc2 = nn.Linear(hidden_size, hidden_size // 2)
        self.fc3 = nn.Linear(hidden_size // 2, 1)  # Output layer for binary classification
        self.dropout = nn.Dropout(0.2)
        
    def forward(self, x):
        # Forward pass through the network
        x = F.relu(self.fc1(x))
        x = self.dropout(x)
        x = F.relu(self.fc2(x))
        x = self.dropout(x)
        x = torch.sigmoid(self.fc3(x))  # Sigmoid for binary classification
        return x

# Example usage:
if __name__ == "__main__":
    # Create a model instance (for example, with 10 input features)
    model = BinaryClassifier(input_size=10, hidden_size=64)
    
    # Print the model architecture
    print("Model Architecture:")
    print(model)
    
    # Example of how to use the model
    sample_input = torch.randn(5, 10)  # Batch of 5 samples with 10 features each
    output = model(sample_input)
    print(f"\\nSample input shape: {sample_input.shape}")
    print(f"Output shape: {output.shape}")
    print(f"Sample output: {output.flatten()}")
'''

# Write the model code to the randomly named file
with open(random_filename, 'w') as f:
    f.write(model_code)

print(f"Binary classification model saved to: {random_filename}")

# Example usage:
# Create a model instance (for example, with 10 input features)
model = BinaryClassifier(input_size=10, hidden_size=64)

# Print the model architecture
print("Model Architecture:")
print(model)

# Example of how to use the model
sample_input = torch.randn(5, 10)  # Batch of 5 samples with 10 features each
output = model(sample_input)
print(f"\nSample input shape: {sample_input.shape}")
print(f"Output shape: {output.shape}")
print(f"Sample output: {output.flatten()}")