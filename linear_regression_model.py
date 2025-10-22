import tensorflow as tf
import numpy as np
import random
import string

# Generate random data for demonstration
def generate_data(num_samples=100):
    X = np.random.randn(num_samples, 1).astype(np.float32)
    # True relationship: y = 2*x + 1 + noise
    y = 2 * X + 1 + 0.1 * np.random.randn(num_samples, 1).astype(np.float32)
    return X, y

# Generate training data
X_train, y_train = generate_data(1000)

# Build the model
model = tf.keras.Sequential([
    tf.keras.layers.Dense(1, input_shape=(1,))
])

# Compile the model
model.compile(optimizer='adam',
              loss='mean_squared_error',
              metrics=['mae'])

# Train the model
print("Training the model...")
history = model.fit(X_train, y_train, epochs=100, verbose=0)

# Print final loss
print(f"Final training loss: {history.history['loss'][-1]:.4f}")

# Test the model
X_test, y_test = generate_data(100)
test_loss = model.evaluate(X_test, y_test, verbose=0)
print(f"Test loss: {test_loss:.4f}")

# Show some predictions
print("\nSample predictions:")
for i in range(5):
    x_sample = X_test[i:i+1]
    pred = model.predict(x_sample, verbose=0)[0][0]
    actual = y_test[i][0]
    print(f"Input: {x_sample[0][0]:.2f}, Predicted: {pred:.2f}, Actual: {actual:.2f}")

print("\nModel summary:")
model.summary()

# Save the model
model.save('linear_regression_trained_model.h5')
print("\nModel saved as 'linear_regression_trained_model.h5'")