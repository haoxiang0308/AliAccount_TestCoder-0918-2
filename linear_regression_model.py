import tensorflow as tf
import numpy as np
import random
import string

# Generate random data for demonstration
def generate_sample_data():
    # Generate random data for features and target
    X = np.random.randn(100, 1).astype(np.float32)
    y = 2 * X + 1 + 0.1 * np.random.randn(100, 1).astype(np.float32)  # y = 2*x + 1 + noise
    return X, y

# Build the model
def create_linear_model():
    model = tf.keras.Sequential([
        tf.keras.layers.Dense(1, input_shape=(1,))
    ])
    
    model.compile(
        optimizer='adam',
        loss='mean_squared_error',
        metrics=['mae']
    )
    
    return model

# Generate sample data
X_train, y_train = generate_sample_data()

# Create the model
model = create_linear_model()

# Display model summary
print("Model Summary:")
model.summary()

# Train the model
print("\nTraining the model...")
history = model.fit(X_train, y_train, epochs=50, verbose=0)

# Print final loss
print(f"Final loss: {history.history['loss'][-1]:.4f}")

# Test the model with a sample
sample_input = np.array([[1.0]], dtype=np.float32)
prediction = model.predict(sample_input)
print(f"Sample prediction for input {sample_input[0][0]}: {prediction[0][0]:.4f}")