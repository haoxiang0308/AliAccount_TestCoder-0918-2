import tensorflow as tf
from tensorflow import keras
from tensorflow.keras import layers
import random
import string

def create_random_filename():
    """Generate a random filename with .py extension"""
    random_chars = ''.join(random.choices(string.ascii_lowercase + string.digits, k=8))
    return f"keras_model_{random_chars}.py"

def create_and_save_model():
    """Create a simple Keras model with one dense layer and save it"""
    # Create a sequential model with one dense layer
    model = keras.Sequential([
        layers.Dense(10, activation='relu', input_shape=(5,)),  # Dense layer with 10 units
        layers.Dense(1, activation='sigmoid')  # Output layer for binary classification
    ])
    
    # Compile the model
    model.compile(
        optimizer='adam',
        loss='binary_crossentropy',
        metrics=['accuracy']
    )
    
    # Display model summary
    model.summary()
    
    # Save the model in SavedModel format
    model.save('simple_dense_model')
    
    print("Model saved successfully!")
    
    # Also save the architecture as JSON
    model_json = model.to_json()
    with open("model_architecture.json", "w") as json_file:
        json_file.write(model_json)
    
    print("Model architecture saved as JSON!")

if __name__ == "__main__":
    # Set random seed for reproducibility
    tf.random.set_seed(42)
    
    # Create and save the model
    create_and_save_model()
    
    # Generate a random filename for this script
    filename = create_random_filename()
    print(f"Random filename would be: {filename}")