import tensorflow as tf

def load_model(model_path):
    model = tf.keras.models.load_model(model_path)
    return model

def predict(model, input_data):
    # Perform prediction
    predictions = model.predict(input_data)
    return predictions

if __name__ == "__main__":
    # Load the model
    model_path = "/app/model.hdf5"
    model = load_model(model_path)

    # Print or use predictions as needed
    print(predictions)