import tensorflow as tf
import numpy as np


def generate_data():
    """Generates synthetic linear data."""
    # True parameters for the linear relationship y = W*x + b
    true_w = 3.0
    true_b = 2.0

    # Generate 1000 data points
    x = np.random.randn(1000, 1).astype(np.float32)
    noise = np.random.randn(1000, 1).astype(np.float32) * 0.01
    y = true_w * x + true_b + noise

    return x, y


def build_and_train_model(x_train, y_train):
    """Builds, compiles, and trains the linear regression model."""
    # Define the model: a single Dense layer for linear regression
    model = tf.keras.Sequential([
        tf.keras.layers.Dense(units=1, input_shape=[1], use_bias=True)
    ])

    # Compile the model with optimizer and loss function
    model.compile(
        optimizer=tf.keras.optimizers.SGD(learning_rate=0.01),
        loss='mean_squared_error'
    )

    # Train the model
    model.fit(x_train, y_train, epochs=100, verbose=0)

    return model


def main():
    """Main function to generate data, train the model, and save it."""
    print("Generating data...")
    x_data, y_data = generate_data()

    # Split data into training and validation sets (80/20 split)
    split_idx = int(0.8 * len(x_data))
    x_train, x_val = x_data[:split_idx], x_data[split_idx:]
    y_train, y_val = y_data[:split_idx], y_data[split_idx:]

    print("Building and training the model...")
    model = build_and_train_model(x_train, y_train)

    # Evaluate the model on the validation set
    print("Evaluating the model...")
    loss = model.evaluate(x_val, y_val, verbose=0)
    print(f"Validation Loss: {loss}")

    # Print the learned weights
    weights, bias = model.layers[0].get_weights()
    print(f"Learned Weight: {weights[0][0]:.4f}, Learned Bias: {bias[0]:.4f}")

    # Save the trained model
    model.save("linear_regression_model.h5")
    print("Model saved as 'linear_regression_model.h5'")


if __name__ == "__main__":
    main()