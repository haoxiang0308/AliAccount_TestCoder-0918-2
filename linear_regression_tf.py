import tensorflow as tf
import numpy as np
import matplotlib.pyplot as plt

# Generate synthetic data for linear regression
np.random.seed(42)
X = 2 * np.random.rand(100, 1)
y = 4 + 3 * X + np.random.randn(100, 1)

# Build the linear regression model
model = tf.keras.Sequential([
    tf.keras.layers.Dense(units=1, input_shape=[1])
])

# Compile the model
model.compile(
    optimizer=tf.keras.optimizers.SGD(learning_rate=0.1),
    loss='mean_squared_error'
)

# Train the model
print("Training the model...")
history = model.fit(X, y, epochs=100, verbose=0)

# Make predictions
X_new = np.array([[0], [2]])
predictions = model.predict(X_new)

print(f"\nModel summary:")
model.summary()

print(f"\nPredictions for X = 0 and X = 2:")
print(predictions)

# Plot the results
plt.scatter(X, y, label='Training data')
plt.plot(X_new, predictions, 'r-', linewidth=2, label='Predictions')
plt.xlabel('X')
plt.ylabel('y')
plt.legend()
plt.title('Linear Regression with TensorFlow')
plt.savefig('linear_regression_result.png')
print("\nPlot saved as 'linear_regression_result.png'")

# Save the trained model
model.save('linear_regression_model.h5')
print("Model saved as 'linear_regression_model.h5'")
