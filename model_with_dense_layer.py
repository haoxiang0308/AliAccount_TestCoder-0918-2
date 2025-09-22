# model_with_dense_layer.py
# This is a simplified representation of a Keras model with one dense layer

class SimpleDenseModel:
    def __init__(self):
        self.input_shape = (5,)
        self.dense_units = 10
        self.output_units = 1
    
    def get_model_info(self):
        return {
            "layer_type": "Dense",
            "input_shape": self.input_shape,
            "dense_units": self.dense_units,
            "output_units": self.output_units,
            "activation": "relu"
        }

# Example usage (commented out since we can't actually run it without TensorFlow)
# model = SimpleDenseModel()
# print(model.get_model_info())

print("Model definition created!")