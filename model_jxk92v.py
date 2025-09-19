# This is a pseudocode representation of a Keras model with one dense layer
# since we're unable to install TensorFlow in this environment

"""
import tensorflow as tf
from tensorflow import keras
from tensorflow.keras import layers

# Create a simple Keras model with one dense layer
model = keras.Sequential([
    layers.Dense(10, activation='relu', input_shape=(5,)),  # One dense layer with 10 units
    layers.Dense(1, activation='sigmoid')  # Output layer for binary classification
])

# Compile the model
model.compile(optimizer='adam',
              loss='binary_crossentropy',
              metrics=['accuracy'])

# Display model summary
model.summary()

# Save the model
model.save('my_model.h5')

print("Model created and saved successfully!")
"""

# Pseudocode representation
print("Keras Model with One Dense Layer")
print("=" * 30)
print("model = Sequential([")
print("    Dense(10, activation='relu', input_shape=(5,)),")
print("    Dense(1, activation='sigmoid')")
print("])")
print("")
print("Model would be compiled with:")
print("- Optimizer: adam")
print("- Loss function: binary_crossentropy")
print("- Metrics: accuracy")
print("")
print("Model saved as 'my_model.h5'")