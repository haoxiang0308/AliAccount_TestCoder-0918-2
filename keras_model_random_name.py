import tensorflow as tf
from tensorflow import keras
from tensorflow.keras import layers

# Create a Sequential model
model = keras.Sequential([
    layers.Dense(10, activation='relu', input_shape=(784,)),  # Example: 10 neurons, ReLU activation, input shape 784
])

# Compile the model (optional for just saving the structure)
model.compile(optimizer='adam', loss='sparse_categorical_crossentropy', metrics=['accuracy'])

# Save the model structure as a Python script
model.save('my_model.h5')  # Save as an HDF5 file, which is common for Keras

print("Model created and saved as my_model.h5")