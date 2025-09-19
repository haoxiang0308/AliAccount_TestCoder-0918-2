import numpy as np
import random
import string

def create_random_filename():
    """Generate a random filename with .py extension"""
    random_chars = ''.join(random.choices(string.ascii_lowercase + string.digits, k=8))
    return f"model_{random_chars}.py"

class SimpleDenseLayer:
    """A simple implementation of a dense layer"""
    def __init__(self, input_size, output_size):
        # Initialize weights and biases randomly
        self.weights = np.random.randn(input_size, output_size) * 0.1
        self.biases = np.random.randn(output_size) * 0.1
    
    def forward(self, inputs):
        """Perform forward pass through the layer"""
        return np.dot(inputs, self.weights) + self.biases

class SimpleModel:
    """A simple model with one dense layer"""
    def __init__(self, input_size=5, output_size=1):
        self.layer = SimpleDenseLayer(input_size, output_size)
    
    def predict(self, inputs):
        """Make predictions with the model"""
        return self.layer.forward(inputs)
    
    def summary(self):
        """Print model information"""
        print("Simple Model with 1 Dense Layer")
        print(f"Layer weights shape: {self.layer.weights.shape}")
        print(f"Layer biases shape: {self.layer.biases.shape}")

def save_model_example():
    """Create and demonstrate the simple model"""
    # Create a model instance
    model = SimpleModel()
    
    # Show model summary
    model.summary()
    
    # Make a sample prediction
    sample_input = np.random.randn(1, 5)
    prediction = model.predict(sample_input)
    
    print(f"\nSample input: {sample_input}")
    print(f"Sample prediction: {prediction}")
    
    return model

if __name__ == "__main__":
    # Set random seed for reproducibility
    np.random.seed(42)
    
    # Create and demonstrate the model
    model = save_model_example()
    
    # Generate a random filename
    filename = create_random_filename()
    print(f"\nThis code would be saved as: {filename}")