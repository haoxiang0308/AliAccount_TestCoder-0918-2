import torch
import torch.nn as nn
import torch.nn.functional as F

class BinaryClassifier(nn.Module):
    """
    A simple neural network for binary classification.
    """
    def __init__(self, input_size):
        super(BinaryClassifier, self).__init__()
        # Define the layers: input -> hidden -> hidden -> output
        self.fc1 = nn.Linear(input_size, 128)
        self.fc2 = nn.Linear(128, 64)
        self.fc3 = nn.Linear(64, 1)  # Single output for binary classification

        # Optional: Add dropout for regularization
        self.dropout = nn.Dropout(p=0.2)

    def forward(self, x):
        # Apply linear transformation followed by activation function
        x = F.relu(self.fc1(x))
        x = self.dropout(x)  # Apply dropout after first activation
        x = F.relu(self.fc2(x))
        x = self.dropout(x)  # Apply dropout after second activation
        # The final layer uses a sigmoid activation to output a probability
        x = torch.sigmoid(self.fc3(x))
        return x

# Example usage:
# model = BinaryClassifier(input_size=10)
# print(model)