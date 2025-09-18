import numpy as np

# Create a simple model with one dense layer
class SimpleDenseModel:
    def __init__(self, input_size=5, output_size=1):
        # Initialize weights and bias randomly
        self.weights = np.random.randn(input_size, output_size) * 0.1
        self.bias = np.random.randn(output_size) * 0.1
    
    def forward(self, x):
        # Simple linear forward pass
        return np.dot(x, self.weights) + self.bias
    
    def save_model(self, filename):
        # Save weights and bias to a file
        np.savez(filename, weights=self.weights, bias=self.bias)
        print(f"Model saved to {filename}")

# Create an instance of the model
model = SimpleDenseModel(input_size=5, output_size=1)

# Print model parameters
print("Model weights shape:", model.weights.shape)
print("Model bias shape:", model.bias.shape)

# Save the model
model.save_model('simple_model.npz')

print("Simple dense layer model created and saved successfully!")