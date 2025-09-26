import tensorflow as tf
import numpy as np

# Generate some dummy data for demonstration
# y = 2 * x + 1 + some_noise
np.random.seed(42)
X = np.random.rand(100, 1).astype(np.float32)
y = 2 * X + 1 + 0.01 * np.random.randn(100, 1).astype(np.float32)

# Define the model using tf.keras.Sequential
model = tf.keras.Sequential([
    tf.keras.layers.Dense(units=1, input_shape=(1,))
])

# Compile the model
model.compile(optimizer='sgd', loss='mean_squared_error')

# Train the model
print("Training the model...")
model.fit(X, y, epochs=100, verbose=0)

# Print the learned parameters (weights and bias)
weights, biases = model.layers[0].get_weights()
print(f"Learned weight: {weights[0][0]:.4f}")
print(f"Learned bias: {biases[0]:.4f}")

# Save the entire model to a file
model.save('linear_regression_model.h5')
print("Model saved as 'linear_regression_model.h5'")