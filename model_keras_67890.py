import tensorflow as tf
from tensorflow import keras
from tensorflow.keras import layers

# Create a simple Sequential model
model = keras.Sequential([
    layers.Dense(10, activation='relu', input_shape=(None, 784))
])

# Display the model's architecture
model.summary()

# Save the model's architecture as a Python script (not a typical .h5 or SavedModel)
# This saves the code to recreate the model, not the weights.
model.save('/workspace/my_model.keras')

print("Model saved successfully!")
print("Model file: /workspace/my_model.keras")