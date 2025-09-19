# Keras model with one dense layer
# This is a simplified version that defines the model structure without training

def create_model():
    """
    Creates a Keras model with one dense layer
    """
    try:
        import tensorflow as tf
        from tensorflow import keras
        from tensorflow.keras import layers
        
        # Create a Sequential model
        model = keras.Sequential()

        # Add one dense layer with 10 units and ReLU activation
        # Input shape is 8 features (arbitrary choice)
        model.add(layers.Dense(10, activation='relu', input_shape=(8,)))

        # Add an output layer for binary classification
        model.add(layers.Dense(1, activation='sigmoid'))

        # Compile the model
        model.compile(optimizer='adam',
                      loss='binary_crossentropy',
                      metrics=['accuracy'])
        
        print("Model created successfully!")
        model.summary()
        return model
        
    except ImportError:
        print("TensorFlow/Keras not available, but the model structure is defined in code")
        # Return a string representation of what the model would be
        model_structure = """
        Sequential Model:
        1. Dense layer: 10 units, ReLU activation, input shape (8,)
        2. Dense layer: 1 unit, Sigmoid activation (for binary classification)
        Optimizer: Adam
        Loss: Binary Crossentropy
        Metrics: Accuracy
        """
        return model_structure

# Create the model
model = create_model()

# Save model information to a text file as well
with open("model_architecture.txt", "w") as f:
    f.write(str(model))

print("Model definition saved.")