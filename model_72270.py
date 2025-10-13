import tensorflow as tf
import numpy as np

# Generate dummy data for linear regression: y = 2 * x + 1
np.random.seed(42)
X = np.random.rand(100, 1).astype(np.float32)
y = 2 * X + 1 + 0.1 * np.random.randn(100, 1).astype(np.float32)

# Create a simple linear regression model using Keras
model = tf.keras.Sequential([
    tf.keras.layers.Dense(units=1, input_shape=(1,))
])

# Compile the model
model.compile(optimizer='sgd', loss='mean_squared_error')

# Train the model
print("Training the model...")
model.fit(X, y, epochs=100, verbose=0)

# Print the learned weights (slope and bias)
slope, bias = model.layers[0].get_weights()
print(f"Learned slope: {slope[0][0]:.4f}")
print(f"Learned bias: {bias[0]:.4f}")

print("Model built and trained successfully!")