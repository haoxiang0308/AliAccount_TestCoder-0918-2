import keras
import numpy as np

# Define a simple Sequential model
model = keras.Sequential([
    keras.layers.Dense(10, activation='relu', input_shape=(5,))  # Example: 5 input features, 10 neurons in the dense layer
])

# Compile the model (optional for saving)
model.compile(optimizer='adam', loss='mse')

# Print the model summary
model.summary()

# Save the model. Using the SavedModel format which is recommended.
model.save('random_model_12345.keras')

print("Model saved successfully as 'random_model_12345.keras'")