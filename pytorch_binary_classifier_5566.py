import torch
import torch.nn as nn
import torch.optim as optim

class BinaryClassifier(nn.Module):
    """
    A simple feedforward neural network for binary classification.
    """
    def __init__(self, input_size, hidden_size1=64, hidden_size2=32, dropout_rate=0.2):
        super(BinaryClassifier, self).__init__()
        self.fc1 = nn.Linear(input_size, hidden_size1)
        self.fc2 = nn.Linear(hidden_size1, hidden_size2)
        self.fc3 = nn.Linear(hidden_size2, 1)
        self.relu = nn.ReLU()
        self.dropout = nn.Dropout(dropout_rate)
        self.sigmoid = nn.Sigmoid()

    def forward(self, x):
        x = self.relu(self.fc1(x))
        x = self.dropout(x)
        x = self.relu(self.fc2(x))
        x = self.dropout(x)
        x = self.sigmoid(self.fc3(x))
        return x

# Example usage:
if __name__ == "__main__":
    # Define model parameters
    INPUT_SIZE = 10  # Number of input features
    model = BinaryClassifier(input_size=INPUT_SIZE)

    # Example input tensor (batch_size=5, input_size=10)
    example_input = torch.randn(5, INPUT_SIZE)

    # Forward pass
    output = model(example_input)
    print(f"Model output shape: {output.shape}") # Should be [5, 1]
    print(f"Output probabilities: {output.squeeze()}")