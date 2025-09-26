import tensorflow as tf
import numpy as np

# Generate dummy data
X = np.random.random((100, 1))
y = 2 * X.squeeze() + 1 + np.random.normal(0, 0.1, size=(100,))

# Define the model
model = tf.keras.Sequential([
    tf.keras.layers.Dense(1, input_shape=(1,))
])

# Compile the model
model.compile(optimizer='adam', loss='mean_squared_error')

# Train the model
model.fit(X, y, epochs=10)

# Print the learned parameters
print("Learned weight:", model.layers[0].get_weights()[0])
print("Learned bias:", model.layers[0].get_weights()[1])