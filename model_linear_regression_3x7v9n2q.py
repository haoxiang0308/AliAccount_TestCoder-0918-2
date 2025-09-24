import tensorflow as tf
import numpy as np

# Generate dummy data for demonstration
num_samples = 1000
X = np.random.randn(num_samples).astype(np.float32)
y = 3.5 * X + 2.0 + np.random.randn(num_samples).astype(np.float32) * 0.1  # y = 3.5x + 2 + noise

# Create a simple linear regression model
model = tf.keras.Sequential([
    tf.keras.layers.Dense(units=1, input_shape=(1,))
])

# Compile the model
model.compile(optimizer='sgd', loss='mean_squared_error')

# Train the model
print("Training the model...")
model.fit(X, y, epochs=100, verbose=0)

# Print the learned weights (slope and intercept)
weights, bias = model.layers[0].get_weights()
print(f"Learned slope (weight): {weights[0][0]:.4f}")
print(f"Learned intercept (bias): {bias[0]:.4f}")

# Make a prediction on a new value
new_X = np.array([1.5], dtype=np.float32)
prediction = model.predict(new_X)
print(f"Prediction for X=1.5: {prediction[0][0]:.4f}")
