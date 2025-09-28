import tensorflow as tf
import numpy as np

# Generate dummy data for demonstration
num_samples = 100
X = np.random.randn(num_samples).astype(np.float32)
# True relationship: y = 2 * x + 1 + noise
y = 2 * X + 1 + 0.1 * np.random.randn(num_samples).astype(np.float32)

# Define the model: A simple linear layer (y = Wx + b)
model = tf.keras.Sequential([
    tf.keras.layers.Dense(units=1, input_shape=(1,))
])

# Compile the model with an optimizer and loss function
model.compile(optimizer='sgd', loss='mean_squared_error')

# Print a summary of the model
print("Model Summary:")
model.summary()

# Train the model
print("\nTraining the model...")
model.fit(X, y, epochs=10, verbose=1)

# Get the learned parameters
W, b = model.layers[0].get_weights()
print(f"\nLearned weight (W): {W[0][0]:.4f}")
print(f"Learned bias (b): {b[0]:.4f}")

# Make a prediction with the trained model
sample_input = np.array([[1.0]])
prediction = model.predict(sample_input)
print(f"\nPrediction for input {sample_input[0][0]}: {prediction[0][0]:.4f}")
print(f"Expected value (2*x + 1): {2 * sample_input[0][0] + 1:.4f}")
