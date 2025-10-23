import tensorflow as tf
import numpy as np
import matplotlib.pyplot as plt

# Generate sample data for linear regression
# y = 2x + 1 + noise
np.random.seed(42)
X = np.random.rand(100, 1).astype(np.float32)
y = 2 * X + 1 + 0.1 * np.random.randn(100, 1).astype(np.float32)

# Create a simple linear regression model using TensorFlow/Keras
model = tf.keras.Sequential([
    tf.keras.layers.Dense(1, input_shape=(1,))
])

# Compile the model
model.compile(optimizer='sgd',  # stochastic gradient descent
              loss='mean_squared_error',
              metrics=['mae'])  # mean absolute error

# Display model summary
print("Model Summary:")
model.summary()

# Train the model
print("\nTraining the model...")
history = model.fit(X, y, epochs=100, verbose=0)

# Get the learned parameters
weights, bias = model.layers[0].get_weights()
print(f"\nLearned parameters:")
print(f"Weight: {weights[0][0]:.3f}")
print(f"Bias: {bias[0]:.3f}")
print(f"Expected: Weight ≈ 2.0, Bias ≈ 1.0")

# Make predictions
predictions = model.predict(X)

# Plot the results
plt.figure(figsize=(10, 6))
plt.scatter(X, y, label='Actual Data', alpha=0.6)
plt.scatter(X, predictions, label='Predictions', alpha=0.6)
plt.xlabel('X')
plt.ylabel('y')
plt.title('Linear Regression with TensorFlow')
plt.legend()
plt.grid(True, alpha=0.3)
plt.show()

# Test the model with new data
test_x = np.array([[0.2], [0.5], [0.8]], dtype=np.float32)
predicted_y = model.predict(test_x)
print(f"\nTest predictions:")
for i in range(len(test_x)):
    print(f"Input: {test_x[i][0]:.1f}, Predicted: {predicted_y[i][0]:.3f}, Expected (2x+1): {2*test_x[i][0]+1:.3f}")