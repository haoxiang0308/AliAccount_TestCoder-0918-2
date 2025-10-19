import torch
import torch.nn as nn
import torch.nn.functional as F
import torch.optim as optim

class BinaryClassifier(nn.Module):
    """
    A PyTorch neural network model for binary classification.
    This model consists of an input layer, two hidden layers, and an output layer.
    """
    
    def __init__(self, input_size, hidden_size1=64, hidden_size2=32, dropout_rate=0.2):
        """
        Initialize the neural network layers.
        
        Args:
            input_size (int): Number of input features
            hidden_size1 (int): Size of the first hidden layer (default: 64)
            hidden_size2 (int): Size of the second hidden layer (default: 32)
            dropout_rate (float): Dropout rate for regularization (default: 0.2)
        """
        super(BinaryClassifier, self).__init__()
        
        # Define the layers
        self.fc1 = nn.Linear(input_size, hidden_size1)  # First hidden layer
        self.fc2 = nn.Linear(hidden_size1, hidden_size2)  # Second hidden layer
        self.fc3 = nn.Linear(hidden_size2, 1)  # Output layer (1 output for binary classification)
        
        # Dropout for regularization
        self.dropout = nn.Dropout(dropout_rate)
        
        # Batch normalization for stable training
        self.bn1 = nn.BatchNorm1d(hidden_size1)
        self.bn2 = nn.BatchNorm1d(hidden_size2)
    
    def forward(self, x):
        """
        Forward pass through the network.
        
        Args:
            x (torch.Tensor): Input tensor of shape (batch_size, input_size)
            
        Returns:
            torch.Tensor: Output tensor of shape (batch_size, 1) with sigmoid activation
        """
        # First hidden layer with ReLU activation and batch normalization
        x = F.relu(self.bn1(self.fc1(x)))
        x = self.dropout(x)
        
        # Second hidden layer with ReLU activation and batch normalization
        x = F.relu(self.bn2(self.fc2(x)))
        x = self.dropout(x)
        
        # Output layer with sigmoid activation for binary classification
        x = torch.sigmoid(self.fc3(x))
        
        return x

def train_model(model, train_loader, criterion, optimizer, epochs=10, device='cpu'):
    """
    Train the binary classifier model.
    
    Args:
        model (nn.Module): The binary classifier model to train
        train_loader (DataLoader): DataLoader for training data
        criterion: Loss function
        optimizer: Optimization algorithm
        epochs (int): Number of training epochs
        device (str): Device to train on ('cpu' or 'cuda')
    """
    model.train()
    for epoch in range(epochs):
        total_loss = 0
        for batch_idx, (data, target) in enumerate(train_loader):
            data, target = data.to(device), target.to(device)
            
            # Zero the gradients
            optimizer.zero_grad()
            
            # Forward pass
            output = model(data)
            
            # Calculate loss
            loss = criterion(output.squeeze(), target.float())
            
            # Backward pass
            loss.backward()
            
            # Update weights
            optimizer.step()
            
            total_loss += loss.item()
        
        avg_loss = total_loss / len(train_loader)
        print(f'Epoch {epoch+1}/{epochs}, Average Loss: {avg_loss:.4f}')

def evaluate_model(model, test_loader, device='cpu'):
    """
    Evaluate the binary classifier model.
    
    Args:
        model (nn.Module): The trained binary classifier model
        test_loader (DataLoader): DataLoader for test data
        device (str): Device to evaluate on ('cpu' or 'cuda')
        
    Returns:
        tuple: (accuracy, total_correct, total_samples)
    """
    model.eval()
    correct = 0
    total = 0
    
    with torch.no_grad():
        for data, target in test_loader:
            data, target = data.to(device), target.to(device)
            outputs = model(data)
            predicted = (outputs > 0.5).float()
            total += target.size(0)
            correct += (predicted.squeeze() == target.float()).sum().item()
    
    accuracy = 100 * correct / total
    return accuracy, correct, total

# Example usage:
if __name__ == "__main__":
    # Example of how to instantiate the model
    input_size = 10  # Example: 10 input features
    model = BinaryClassifier(input_size=input_size)
    
    # Example of how to set up training
    # criterion = nn.BCELoss()  # Binary Cross Entropy Loss
    # optimizer = optim.Adam(model.parameters(), lr=0.001)
    
    print("Binary Classifier Model Created Successfully!")
    print(f"Model Architecture:\n{model}")