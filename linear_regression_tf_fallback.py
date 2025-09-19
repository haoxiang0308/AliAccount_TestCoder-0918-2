"""
Linear Regression with TensorFlow
This script demonstrates how to build and train a simple linear regression model using TensorFlow.
"""

try:
    import tensorflow as tf
    import numpy as np
    import matplotlib.pyplot as plt
    DEPENDENCIES_AVAILABLE = True
    print("All dependencies are available.")
except ImportError as e:
    DEPENDENCIES_AVAILABLE = False
    print(f"Some dependencies are not available: {e}")
    print("This script requires TensorFlow and Matplotlib to run.")
    print("You can install them using: pip install tensorflow matplotlib")

def create_and_train_model():
    """Create and train a linear regression model."""
    if not DEPENDENCIES_AVAILABLE:
        print("Skipping model creation due to missing dependencies.")
        return
    
    # Generate sample data
    np.random.seed(42)
    X = np.random.randn(100, 1).astype(np.float32)
    y = 2 * X + 1 + 0.1 * np.random.randn(100, 1).astype(np.float32)  # y = 2x + 1 + noise

    # Create TensorFlow model
    model = tf.keras.Sequential([
        tf.keras.layers.Dense(1, input_shape=(1,))
    ])

    # Compile the model
    model.compile(
        optimizer='sgd',
        loss='mean_squared_error'
    )

    # Train the model
    print("Training the model...")
    history = model.fit(X, y, epochs=100, verbose=0)

    # Evaluate the model
    loss = model.evaluate(X, y, verbose=0)
    print(f"Final loss: {loss}")

    # Make predictions
    predictions = model.predict(X[:5])
    print(f"Sample predictions: {predictions.flatten()}")
    print(f"Actual values: {y[:5].flatten()}")

    # Save the model
    model.save('linear_regression_model.h5')
    print("Model saved as 'linear_regression_model.h5'")
    
    return model

if __name__ == "__main__":
    model = create_and_train_model()