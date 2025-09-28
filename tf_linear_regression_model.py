import tensorflow as tf
import numpy as np

# Generate dummy data for demonstration
num_samples = 1000
X = np.random.randn(num_samples).astype(np.float32)
true_slope = 2.5
true_intercept = -1.3
y = true_slope * X + true_intercept + np.random.randn(num_samples).astype(np.float32) * 0.1

# Define the model using Keras Sequential API
model = tf.keras.Sequential([
    tf.keras.layers.Dense(units=1, input_shape=(1,))
])

# Compile the model
model.compile(optimizer='sgd', loss='mean_squared_error')

# Train the model
print("Training the model...")
model.fit(X, y, epochs=100, verbose=0)

# Print final weights
slope, intercept = model.layers[0].get_weights()
print(f"Learned slope: {slope[0][0]:.3f}, Learned intercept: {intercept[0]:.3f}")
print(f"True slope: {true_slope:.3f}, True intercept: {true_intercept:.3f}")

# Save the model's weights
model.save_weights('/workspace/trained_model.h5')
print("Model saved to /workspace/trained_model.h5")