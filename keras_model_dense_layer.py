import tensorflow as tf
from tensorflow import keras
from tensorflow.keras import layers
import numpy as np

# Create a simple model with one dense layer
model = keras.Sequential([
    layers.Dense(10, activation='relu', input_shape=(5,))  # Example: 10 neurons, ReLU activation, 5 input features
])

# Display model summary
model.summary()

# Compile the model
model.compile(optimizer='adam',
              loss='sparse_categorical_crossentropy',
              metrics=['accuracy'])

# Example: Create some dummy data to test the model
x_train = np.random.random((100, 5))
y_train = np.random.randint(0, 10, (100,))

# Train the model for a few epochs (just as an example)
# model.fit(x_train, y_train, epochs=5, verbose=1)

# Save the model in Keras format
model.save('simple_dense_model.keras')

print("Keras model with one dense layer has been created and saved!")