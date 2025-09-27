import torch
import torch.nn as nn
import torch.nn.functional as F

class BinaryClassifier(nn.Module):
    """
    A simple neural network for binary classification.
    """
    def __init__(self, input_size, hidden_size1=64, hidden_size2=32):
        """
        Initializes the layers of the neural network.

        Args:
            input_size (int): The number of input features.
            hidden_size1 (int): Number of neurons in the first hidden layer. Default is 64.
            hidden_size2 (int): Number of neurons in the second hidden layer. Default is 32.
        """
        super(BinaryClassifier, self).__init__()
        # First hidden layer
        self.fc1 = nn.Linear(input_size, hidden_size1)
        # Second hidden layer
        self.fc2 = nn.Linear(hidden_size1, hidden_size2)
        # Output layer
        self.fc3 = nn.Linear(hidden_size2, 1)
        # Dropout layer for regularization
        self.dropout = nn.Dropout(0.2)
        # Activation function for hidden layers
        self.relu = nn.ReLU()

    def forward(self, x):
        """
        Defines the forward pass of the model.

        Args:
            x (torch.Tensor): Input tensor of shape (batch_size, input_size).

        Returns:
            torch.Tensor: Output tensor of shape (batch_size, 1) representing the logit.
        """
        # Apply first linear transformation and activation
        x = self.relu(self.fc1(x))
        x = self.dropout(x)
        # Apply second linear transformation and activation
        x = self.relu(self.fc2(x))
        x = self.dropout(x)
        # Apply final linear transformation to get the logit
        x = self.fc3(x)
        return x

# Example usage:
if __name__ == "__main__":
    # Define model parameters
    INPUT_SIZE = 10  # Example: 10 input features
    model = BinaryClassifier(input_size=INPUT_SIZE)

    # Print model architecture
    print(model)

    # Example forward pass with a batch of 5 samples
    example_input = torch.randn(5, INPUT_SIZE)
    logits = model(example_input)
    print(f"Output shape: {logits.shape}") # Should be [5, 1]
    probabilities = torch.sigmoid(logits)
    print(f"Output probabilities: {probabilities.squeeze()}")