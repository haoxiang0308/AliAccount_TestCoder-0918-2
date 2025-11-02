import torch
import torch.nn as nn
import torch.nn.functional as F
import numpy as np

class BinaryClassifier(nn.Module):
    """
    A simple neural network for binary classification using PyTorch.
    """
    def __init__(self, input_size, hidden_sizes=[64, 32]):
        """
        Initialize the neural network.
        
        Args:
            input_size (int): Number of input features
            hidden_sizes (list): List of hidden layer sizes
        """
        super(BinaryClassifier, self).__init__()
        
        # Create layers
        layers = []
        prev_size = input_size
        
        for hidden_size in hidden_sizes:
            layers.append(nn.Linear(prev_size, hidden_size))
            layers.append(nn.ReLU())
            layers.append(nn.Dropout(0.2))  # Add dropout for regularization
            prev_size = hidden_size
        
        # Output layer for binary classification (single output)
        layers.append(nn.Linear(prev_size, 1))
        layers.append(nn.Sigmoid())  # Sigmoid for binary classification
        
        self.network = nn.Sequential(*layers)
    
    def forward(self, x):
        """
        Forward pass through the network.
        
        Args:
            x (torch.Tensor): Input tensor
            
        Returns:
            torch.Tensor: Output probabilities for binary classification
        """
        return self.network(x)

# Example usage and testing
if __name__ == "__main__":
    # Example: Create a model for a dataset with 10 features
    input_size = 10
    model = BinaryClassifier(input_size=input_size)
    
    # Print model architecture
    print("Model Architecture:")
    print(model)
    print()
    
    # Test with a random input batch
    batch_size = 32
    test_input = torch.randn(batch_size, input_size)
    
    # Forward pass
    with torch.no_grad():
        output = model(test_input)
    
    print(f"Input shape: {test_input.shape}")
    print(f"Output shape: {output.shape}")
    print(f"Sample outputs (first 5): {output.flatten()[:5]}")
    
    # Example of how to use with loss function
    criterion = nn.BCELoss()  # Binary Cross Entropy Loss
    targets = torch.randint(0, 2, (batch_size, 1)).float()  # Random binary targets
    loss = criterion(output, targets)
    print(f"Example loss: {loss.item():.4f}")
    
    # Example of saving the model
    torch.save(model.state_dict(), "binary_classifier_model.pth")
    print("Model saved as 'binary_classifier_model.pth'")
    
    # Example of loading the model
    new_model = BinaryClassifier(input_size=input_size)
    new_model.load_state_dict(torch.load("binary_classifier_model.pth"))
    print("Model loaded successfully!")