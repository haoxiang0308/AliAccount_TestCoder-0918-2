import torch
import torch.nn as nn
import torch.optim as optim

class BinaryClassifier(nn.Module):
    """
    A simple neural network for binary classification.
    """
    def __init__(self, input_size):
        super(BinaryClassifier, self).__init__()
        self.fc1 = nn.Linear(input_size, 128)
        self.relu1 = nn.ReLU()
        self.dropout1 = nn.Dropout(0.1)
        self.fc2 = nn.Linear(128, 64)
        self.relu2 = nn.ReLU()
        self.dropout2 = nn.Dropout(0.1)
        self.fc3 = nn.Linear(64, 1)
        self.sigmoid = nn.Sigmoid()

    def forward(self, x):
        x = self.fc1(x)
        x = self.relu1(x)
        x = self.dropout1(x)
        x = self.fc2(x)
        x = self.relu2(x)
        x = self.dropout2(x)
        x = self.fc3(x)
        x = self.sigmoid(x)
        return x

# Example usage:
if __name__ == "__main__":
    # Define model for a dataset with 10 features
    model = BinaryClassifier(input_size=10)
    
    # Example input batch (batch_size=32, features=10)
    sample_input = torch.randn(32, 10)
    
    # Get model prediction
    output = model(sample_input)
    print(f"Model output shape: {output.shape}") # Should be [32, 1]
    print(f"Sample output (first 5): {output[:5].flatten()}")