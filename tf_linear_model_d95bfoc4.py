import tensorflow as tf
import numpy as np

# Generate small random data for linear regression
def generate_data(num_samples=100):
    X = np.random.randn(num_samples, 1).astype(np.float32)
    y = 2.5 * X + 1.0 + 0.1 * np.random.randn(num_samples, 1).astype(np.float32)  # y = 2.5x + 1 + noise
    return X, y

# Generate small training data
X_train, y_train = generate_data(100)

# Build the model
model = tf.keras.Sequential([
    tf.keras.layers.Dense(units=1, input_shape=(1,))
])

# Compile the model
model.compile(
    optimizer='sgd',
    loss='mean_squared_error',
    metrics=['mae']
)

# Train the model
print("Training the linear regression model...")
history = model.fit(X_train, y_train, epochs=5, verbose=1)

# Print final loss
print(f"Final loss: {history.history['loss'][-1]:.4f}")

# Get the learned parameters
weights, bias = model.layers[0].get_weights()
print(f"Learned weight: {weights[0][0]:.4f}")
print(f"Learned bias: {bias[0]:.4f}")

# Test the model
X_test, y_test = generate_data(20)
predictions = model.predict(X_test)
print(f"Test loss: {model.evaluate(X_test, y_test, verbose=0):.4f}")

print("Linear regression model built and trained successfully!")