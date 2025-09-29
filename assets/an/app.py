import io
from PIL import Image
import numpy as np
from flask import Flask, request,jsonify
from predict import load_model,predict
from skimage.transform import resize
app = Flask(__name__)
@app.route('/process_image', methods=['POST'])
def process_image():
    # Check if the request contains a file
    if 'image' not in request.files:
        return 'No image provided', 400
    
    # Get the file from the request
    image_file = request.files['image']

    # Read the image file and convert it to a numpy array
    image = Image.open(image_file)
    image_array = np.array(image)
    model =load_model("/app/model.hdf5")
    # Process the image as needed (e.g., resize, normalize, etc.)
    image_array = resize(image_array, (128, 128))
    image_array = np.expand_dims(image_array, axis=0)
    # Make predictions
    predictions = predict(model, image_array)  # Pass both model and image data

    # Return predictions as JSON response
    
    return jsonify({'predictions': predictions.tolist()[0][0]})
