import 'package:flutter/material.dart';
import 'package:camera/camera.dart';
import 'package:http/http.dart' as http;
import 'dart:io';

class Seller extends StatefulWidget {
  @override
  _SellerState createState() => _SellerState();
}

class _SellerState extends State<Seller> {
  late CameraController controller;
  TextEditingController gemzonIdController = TextEditingController();
  bool picturesTaken = false;

  @override
  void initState() {
    super.initState();
    initializeCamera();
  }

  void initializeCamera() async {
    List<CameraDescription> cameras = await availableCameras();
    controller = CameraController(cameras[0], ResolutionPreset.high);
    await controller.initialize();
    if (mounted) {
      setState(() {});
    }
  }

  @override
  void dispose() {
    controller.dispose();
    http.Client().close();
    gemzonIdController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (!controller.value.isInitialized) {
      return Container();
    }

    return Scaffold(
      appBar: AppBar(
        title: Text('Gemzon Seller'),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            AspectRatio(
              aspectRatio: controller.value.aspectRatio,
              child: CameraPreview(controller),
            ),
            SizedBox(height: 12),
            TextField(
              controller: gemzonIdController,
              decoration: InputDecoration(
                labelText: 'Enter Gemzon ID',
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 12),
            ElevatedButton(
              onPressed: () {
                if (gemzonIdController.text.isNotEmpty) {
                  takeAndSendPictures();
                } else {
                  showAlertDialog(
                    context,
                    'Gemzon ID Required',
                    'Please enter a Gemzon ID before taking and sending pictures.',
                  );
                }
              },
              child: Text('Take and Send Pictures with Gemzon ID'),
            ),
            SizedBox(height: 12),
            if (picturesTaken)
              Text(
                'Successfully took and sent 10 pictures!',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: Colors.green,
                ),
              ),
          ],
        ),
      ),
    );
  }

  void takeAndSendPictures() async {
    try {
      String gemzonId = gemzonIdController.text;

      // Take and send the pictures
      for (int i = 0; i < 10; i++) {
        XFile picture = await controller.takePicture();
        await sendPictureToApi(File(picture.path), gemzonId, index: i);
      }

      setState(() {
        picturesTaken = true;
      });

      print('Gemzon ID and Pictures sent successfully');
    } catch (e) {
      print('Error sending Gemzon ID and Pictures to API: $e');
    }
  }

  Future<void> sendPictureToApi(File pictureFile, String gemzonId,
      {required int index}) async {
    try {
      var request = http.MultipartRequest(
          'POST', Uri.parse('http://192.168.225.68:8081/app-file'));

      // Set necessary headers
      request.headers['Content-Type'] = 'multipart/form-data';

      // Add 'image' part
      request.files.add(http.MultipartFile(
        "image",
        pictureFile.readAsBytes().asStream(),
        pictureFile.lengthSync(),
        filename: 'image_${gemzonId}_$index.jpg',
      ));

      // Add 'id' field
      request.fields['id'] = gemzonId;

      // Log request details
      print('Request URL: ${request.url}');
      print('Request Method: ${request.method}');
      print('Request Headers: ${request.headers}');
      print('Request Files: ${request.files}');
      print('Request Fields: ${request.fields}');

      var response = await request.send();

      if (response.statusCode == 200) {
        print('Picture sent successfully');
      } else {
        print('Failed to send picture. Status code: ${response.statusCode}');
        print('Response body: ${await response.stream.bytesToString()}');
      }
    } catch (e) {
      print('Error sending picture to API: $e');
    }
  }

  void showAlertDialog(BuildContext context, String title, String content) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text(title),
          content: Text(content),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: Text('OK'),
            ),
          ],
        );
      },
    );
  }
}
