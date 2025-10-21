import tensorflow as tf
import numpy as np
import matplotlib.pyplot as plt

# Set random seed for reproducibility
tf.random.set_seed(42)
np.random.seed(42)

# Generate synthetic data for linear regression
num_samples = 1000
X = np.random.randn(num_samples, 1).astype(np.float32)
# True parameters: slope = 2.5, intercept = -1.3
y = 2.5 * X + (-1.3) + 0.5 * np.random.randn(num_samples, 1).astype(np.float32)

# Create a simple linear regression model using TensorFlow/Keras
model = tf.keras.Sequential([
    tf.keras.layers.Dense(units=1, input_shape=(1,))
])

# Compile the model
model.compile(
    optimizer='adam',
    loss='mean_squared_error',
    metrics=['mae']
)

# Display model summary
print("Model Summary:")
model.summary()

# Train the model
print("\nTraining the model...")
history = model.fit(
    X, y,
    epochs=100,
    batch_size=32,
    validation_split=0.2,
    verbose=1
)

# Get the learned parameters
weights, bias = model.layers[0].get_weights()
print(f"\nLearned parameters:")
print(f"Slope (weight): {weights[0][0]:.3f}")
print(f"Intercept (bias): {bias[0]:.3f}")
print(f"True parameters: slope=2.500, intercept=-1.300")

# Evaluate the model
loss, mae = model.evaluate(X, y, verbose=0)
print(f"\nFinal loss (MSE): {loss:.3f}")
print(f"Mean Absolute Error: {mae:.3f}")

# Make predictions
predictions = model.predict(X[:5])
print(f"\nFirst 5 actual values: {y[:5].flatten()}")
print(f"First 5 predicted values: {predictions.flatten()}")

# Plot training history
plt.figure(figsize=(12, 4))

plt.subplot(1, 2, 1)
plt.plot(history.history['loss'], label='Training Loss')
plt.plot(history.history['val_loss'], label='Validation Loss')
plt.title('Model Loss')
plt.xlabel('Epoch')
plt.ylabel('Loss')
plt.legend()

plt.subplot(1, 2, 2)
plt.scatter(X, y, alpha=0.5, label='Data points')
plt.scatter(X, model.predict(X), alpha=0.5, label='Predictions')
plt.title('Actual vs Predicted')
plt.xlabel('X')
plt.ylabel('y')
plt.legend()

plt.tight_layout()
plt.show()

print("\nLinear regression model completed successfully!")