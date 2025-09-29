import requests
import json

# URL of your Flask application
url = 'http://127.0.0.1:300/process_image'

# Replace '/path/to/your/image.jpg' with the actual path to your image file
files = {'image': open('C:/Users/HP/Downloads/RGB_GAN_step897_059.jpg', 'rb')}

# Make the POST request with SSL version specified
response = requests.post(url, files=files)

# Print the response
print(response.text)
