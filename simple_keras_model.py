import tensorflow as tf
from tensorflow import keras
import numpy as np

# Create a simple Keras model with one dense layer
model = keras.Sequential([
    keras.layers.Dense(10, activation='relu', input_shape=(5,)),
    keras.layers.Dense(1, activation='sigmoid')
])

# Compile the model
model.compile(optimizer='adam',
              loss='binary_crossentropy',
              metrics=['accuracy'])

# Print model summary
model.summary()

# Save the model architecture to a file (weights are randomly initialized)
model.save_weights('simple_model_weights.h5')

# Save the entire model
model.save('simple_model.h5')

print("Model created and saved successfully!")