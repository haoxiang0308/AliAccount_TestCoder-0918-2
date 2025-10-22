import tensorflow as tf
import numpy as np
import matplotlib.pyplot as plt

# Generate random data for linear regression
def generate_data(num_samples=100):
    X = np.random.randn(num_samples, 1).astype(np.float32)
    # True relationship: y = 3*x + 2 + noise
    y = 3 * X + 2 + 0.2 * np.random.randn(num_samples, 1).astype(np.float32)
    return X, y

# Generate training data
X_train, y_train = generate_data(500)

# Build the linear regression model
model = tf.keras.Sequential([
    tf.keras.layers.Dense(units=1, input_shape=(1,))
])

# Compile the model
model.compile(optimizer='sgd',  # stochastic gradient descent
              loss='mean_squared_error',
              metrics=['mae'])

# Display model architecture
print("Model Architecture:")
model.summary()

# Train the model
print("\nTraining the model...")
history = model.fit(X_train, y_train, epochs=100, verbose=0)

# Print final loss
print(f"Final training loss: {history.history['loss'][-1]:.4f}")

# Generate test data
X_test, y_test = generate_data(50)
test_loss = model.evaluate(X_test, y_test, verbose=0)
print(f"Test loss: {test_loss:.4f}")

# Show some predictions
print("\nSample predictions:")
for i in range(5):
    x_sample = X_test[i:i+1]
    pred = model.predict(x_sample, verbose=0)[0][0]
    actual = y_test[i][0]
    print(f"Input: {x_sample[0][0]:.2f}, Predicted: {pred:.2f}, Actual: {actual:.2f}")

# Get the learned weights
weights, bias = model.layers[0].get_weights()
print(f"\nLearned weight: {weights[0][0]:.2f}, Learned bias: {bias[0]:.2f}")
print("True weight: 3.00, True bias: 2.00")

# Plot training history
plt.figure(figsize=(12, 4))

plt.subplot(1, 2, 1)
plt.plot(history.history['loss'])
plt.title('Model Loss')
plt.xlabel('Epoch')
plt.ylabel('Loss')
plt.grid(True)

# Plot predictions vs actual
plt.subplot(1, 2, 2)
predictions = model.predict(X_test, verbose=0)
plt.scatter(y_test, predictions, alpha=0.5)
plt.plot([y_test.min(), y_test.max()], [y_test.min(), y_test.max()], 'r--', lw=2)
plt.xlabel('Actual Values')
plt.ylabel('Predicted Values')
plt.title('Actual vs Predicted Values')
plt.grid(True)

plt.tight_layout()
plt.savefig('linear_regression_results.png')
print("\nPlot saved as 'linear_regression_results.png'")

# Save the trained model
model.save('linear_regression_model.h5')
print("Model saved as 'linear_regression_model.h5'")