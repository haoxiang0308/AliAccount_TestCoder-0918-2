import tensorflow as tf
from tensorflow import keras
from tensorflow.keras import layers

# Create a simple Sequential model
model = keras.Sequential([
    layers.Dense(10, activation='relu', input_shape=(784,)),  # Example: 784 input units, 10 output units
])

# Print model summary
model.summary()

# Compile the model (optional for just saving the architecture)
model.compile(optimizer='adam', loss='sparse_categorical_crossentropy')

# Save the model structure (architecture) to a file
model.save('my_keras_model.h5')  # Saves as an HDF5 file
# Alternatively, save the architecture only in JSON format:
# with open('model_architecture.json', 'w') as f:
#     f.write(model.to_json())