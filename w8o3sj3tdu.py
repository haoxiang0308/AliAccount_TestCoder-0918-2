import tensorflow as tf
from tensorflow import keras
from tensorflow.keras import layers
import numpy as np

# Define the model
model = keras.Sequential([
    layers.Dense(1, input_shape=(1,), activation='linear')  # Single dense layer
])

# Compile the model
model.compile(optimizer='adam', loss='mean_squared_error')

# Print model summary
model.summary()

# Save the model (example data is needed for saving in some formats)
# Using dummy data for a single input/output
dummy_X = np.array([[1.0]])
dummy_y = np.array([[2.0]])

# Fit the model briefly to initialize weights (optional for saving)
model.fit(dummy_X, dummy_y, epochs=1, verbose=0)

# Save the entire model
model.save('my_keras_model.h5')
print("Model saved successfully as my_keras_model.h5")
