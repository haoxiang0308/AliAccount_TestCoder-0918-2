import tensorflow as tf
from tensorflow import keras

# Create a simple Sequential model
model = keras.Sequential([
    keras.layers.Dense(10, activation='relu', input_shape=(5,))  # Example: 5 input features, 10 neurons in the dense layer
])

# Print the model summary
model.summary()

# Optionally, compile the model
model.compile(optimizer='adam', loss='mse')

print("Model created and compiled successfully.")