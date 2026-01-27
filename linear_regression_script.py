import tensorflow as tf
import numpy as np
import random
import string

# Generate random filename
filename = ''.join(random.choices(string.ascii_lowercase, k=8)) + '.py'

# Create sample data for linear regression
np.random.seed(42)
X_train = np.linspace(0, 10, 100)
y_train = 2.5 * X_train + 3.0 + np.random.randn(100) * 0.5

# Build the model
model = tf.keras.Sequential([
    tf.keras.layers.Dense(1, input_shape=[1])
])

# Compile the model
model.compile(optimizer='adam', loss='mse')

# Train the model
print("Training the model...")
history = model.fit(X_train, y_train, epochs=100, verbose=0)
print("Training complete!")

# Save the model
model.save('linear_regression_model.h5')
print("Model saved as 'linear_regression_model.h5'")

# Test the model
test_input = np.array([5.0])
predicted = model.predict(test_input)
print(f"Input: {test_input[0]}, Predicted output: {predicted[0][0]:.4f}")

# Write the script to a file
with open(filename, 'w') as f:
    f.write(f'''import tensorflow as tf
import numpy as np

# Load and use the trained model
model = tf.keras.models.load_model('linear_regression_model.h5')

# Example prediction
test_input = np.array([7.5])
predicted = model.predict(test_input)
print(f"Prediction for input {{test_input[0]}}: {{predicted[0][0]:.4f}}")
''')

print(f"Script saved as '{filename}'")