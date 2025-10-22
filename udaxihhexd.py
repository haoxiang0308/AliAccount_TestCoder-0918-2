import tensorflow as tf
import numpy as np

# Set random seed for reproducibility
np.random.seed(42)
tf.random.set_seed(42)

# Generate some sample data for linear regression
X = np.random.randn(100, 1).astype(np.float32)
y = 2 * X + 1 + 0.1 * np.random.randn(100, 1).astype(np.float32)

# Create a simple linear regression model
model = tf.keras.Sequential([
    tf.keras.layers.Dense(1, input_shape=(1,))
])

# Compile the model
model.compile(
    optimizer='adam',
    loss='mean_squared_error',
    metrics=['mae']
)

# Train the model
print("Training the model...")
history = model.fit(X, y, epochs=50, verbose=0)

# Print final loss
print(f"Final loss: {history.history['loss'][-1]:.4f}")

# Print model summary
print("\nModel Summary:")
model.summary()

# Make a prediction
sample_prediction = model.predict(X[:5])
print(f"\nSample predictions vs actual values:")
for i in range(5):
    print(f"X: {X[i][0]:.2f}, Predicted: {sample_prediction[i][0]:.2f}, Actual: {y[i][0]:.2f}")
