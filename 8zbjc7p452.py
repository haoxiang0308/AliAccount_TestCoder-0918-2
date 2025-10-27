import tensorflow as tf
import numpy as np
import random
import string

# Generate random data for linear regression
def generate_data(num_samples=100):
    X = np.random.randn(num_samples, 1).astype(np.float32)
    # True parameters: slope = 2.0, intercept = 1.0 with some noise
    y = 2.0 * X + 1.0 + 0.1 * np.random.randn(num_samples, 1).astype(np.float32)
    return X, y

# Generate training data
X_train, y_train = generate_data(1000)

# Create a simple linear regression model
model = tf.keras.Sequential([
    tf.keras.layers.Dense(1, input_shape=(1,))
])

# Compile the model
model.compile(
    optimizer='sgd',
    loss='mean_squared_error',
    metrics=['mae']
)

# Train the model
print("Training the model...")
history = model.fit(X_train, y_train, epochs=100, verbose=0)

# Print final loss
print(f"Final loss: {history.history['loss'][-1]:.4f}")

# Test the model
X_test, y_test = generate_data(10)
predictions = model.predict(X_test)

print("Sample predictions vs actual values:")
for i in range(5):
    print(f"X: {X_test[i][0]:.2f}, Predicted: {predictions[i][0]:.2f}, Actual: {y_test[i][0]:.2f}")

# Print the learned parameters (slope and intercept)
weights, bias = model.layers[0].get_weights()
print(f"\nLearned parameters:")
print(f"Slope: {weights[0][0]:.4f}")
print(f"Intercept: {bias[0]:.4f}")
print(f"True parameters: slope=2.0, intercept=1.0")