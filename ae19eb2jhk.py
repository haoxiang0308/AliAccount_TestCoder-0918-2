import tensorflow as tf
import numpy as np
import matplotlib.pyplot as plt

# Generate random data for linear regression
np.random.seed(42)  # For reproducible results
X = np.random.randn(100, 1).astype(np.float32)
y = 3 * X + 2 + 0.5 * np.random.randn(100, 1).astype(np.float32)  # y = 3*x + 2 + noise

# Define the model
model = tf.keras.Sequential([
    tf.keras.layers.Dense(1, input_shape=(1,))
])

# Compile the model
model.compile(
    optimizer='sgd',  # Stochastic Gradient Descent
    loss='mean_squared_error',
    metrics=['mae']
)

# Display model summary
print("Model Architecture:")
model.summary()

# Train the model
print("\nTraining the model...")
history = model.fit(X, y, epochs=100, verbose=0)

print(f"Training completed. Final loss: {history.history['loss'][-1]:.4f}")

# Get the learned parameters
weights, bias = model.layers[0].get_weights()
print(f"Learned weight: {weights[0][0]:.4f}")
print(f"Learned bias: {bias[0]:.4f}")

# Test the model
test_input = np.array([[1.0]], dtype=np.float32)
prediction = model.predict(test_input)
print(f"Test prediction for input {test_input[0][0]}: {prediction[0][0]:.4f}")

# Optional: Plot the results
plt.figure(figsize=(10, 6))
plt.scatter(X, y, alpha=0.5, label='Data points')
# Plot the regression line
x_line = np.linspace(X.min(), X.max(), 100).reshape(-1, 1).astype(np.float32)
y_line = model.predict(x_line)
plt.plot(x_line, y_line, color='red', label='Learned regression line')
plt.xlabel('X')
plt.ylabel('y')
plt.title('Linear Regression with TensorFlow')
plt.legend()
plt.grid(True)
plt.show()

print("\nModel saved successfully!")