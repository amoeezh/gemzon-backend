import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:camera/camera.dart';
import 'package:http/http.dart' as http;
import 'dart:io';
import 'package:flutter_xlider/flutter_xlider.dart';
import 'package:flutter_switch/flutter_switch.dart';
import 'package:image/image.dart' as img;

late List<CameraDescription> cameras;

class CameraScreen extends StatefulWidget {
  @override
  _CameraScreenState createState() => _CameraScreenState();
}

class _CameraScreenState extends State<CameraScreen> {
  late CameraController controller;
  bool picturesTaken = false;
  double brightnessValue = 0.0;
  double toneValue = 0.0;
  bool eclipseFilterEnabled = false;

  @override
  void initState() {
    super.initState();
    controller = CameraController(cameras[0], ResolutionPreset.high);
    initializeCamera();
  }

  void initializeCamera() async {
    await controller.initialize();
    if (mounted) {
      setState(() {});
    }
  }

  @override
  void dispose() {
    controller.dispose();
    http.Client().close(); // Close the http client
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (!controller.value.isInitialized) {
      return Container();
    }

    double screenHeight = MediaQuery.of(context).size.width * 3 / 4;

    return Scaffold(
      body: Column(
        children: [
          Container(
            height: screenHeight,
            child: CameraPreview(controller),
          ),
          // Sliders and Toggle Button
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [
                Row(
                  children: [
                    Text('Brightness:', style: TextStyle(fontSize: 12)),
                    SizedBox(width: 8),
                    Expanded(
                      child: FlutterSlider(
                        values: [brightnessValue],
                        max: 100,
                        min: -100,
                        onDragging: (handlerIndex, lowerValue, upperValue) {
                          setState(() {
                            brightnessValue = lowerValue;
                          });
                        },
                        trackBar: FlutterSliderTrackBar(
                          activeTrackBar: BoxDecoration(
                            color: Colors.purple,
                          ),
                        ),
                        handler: FlutterSliderHandler(
                          decoration: BoxDecoration(
                            color: Colors.purple,
                            shape: BoxShape.circle,
                          ),
                        ),
                      ),
                    ),
                    SizedBox(width: 8),
                    Text('${brightnessValue.toInt()}',
                        style: TextStyle(fontSize: 12)),
                  ],
                ),
                SizedBox(height: 8),
                Row(
                  children: [
                    Text('Tone:', style: TextStyle(fontSize: 12)),
                    SizedBox(width: 8),
                    Expanded(
                      child: FlutterSlider(
                        values: [toneValue],
                        max: 100,
                        min: -100,
                        onDragging: (handlerIndex, lowerValue, upperValue) {
                          setState(() {
                            toneValue = lowerValue;
                          });
                        },
                        trackBar: FlutterSliderTrackBar(
                          activeTrackBar: BoxDecoration(
                            color: Colors.purple,
                          ),
                        ),
                        handler: FlutterSliderHandler(
                          decoration: BoxDecoration(
                            color: Colors.purple,
                            shape: BoxShape.circle,
                          ),
                        ),
                      ),
                    ),
                    SizedBox(width: 8),
                    Text('${toneValue.toInt()}',
                        style: TextStyle(fontSize: 12)),
                  ],
                ),
                SizedBox(height: 8),
                Row(
                  children: [
                    Text('Eclipse Filter:', style: TextStyle(fontSize: 12)),
                    SizedBox(width: 8),
                    FlutterSwitch(
                      width: 50.0,
                      height: 24.0,
                      valueFontSize: 10.0,
                      toggleSize: 20.0,
                      value: eclipseFilterEnabled,
                      borderRadius: 20.0,
                      padding: 2.0,
                      activeToggleColor: Colors.purple,
                      inactiveToggleColor: Colors.grey,
                      activeSwitchBorder: Border.all(
                        color: Colors.purple,
                      ),
                      inactiveSwitchBorder: Border.all(
                        color: Colors.grey,
                      ),
                      activeColor: Colors.purple,
                      inactiveColor: Colors.grey,
                      activeIcon: Icon(
                        Icons.check,
                        size: 12,
                        color: Colors.white,
                      ),
                      inactiveIcon: Icon(
                        Icons.close,
                        size: 12,
                        color: Colors.white,
                      ),
                      onToggle: (value) {
                        setState(() {
                          eclipseFilterEnabled = value;
                        });
                      },
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: ElevatedButton(
        onPressed: () {
          takeMultiplePictures();
        },
        child: Text('Take Pictures'),
      ),
    );
  }

  void takeMultiplePictures() async {
    for (int i = 0; i < 10; i++) {
      await takePicture();
    }
    setState(() {
      picturesTaken = true;
    });
  }

  Future<void> takePicture() async {
    try {
      XFile picture = await controller.takePicture();
      // Save the picture or do something with it
      print('Picture $picture taken');

      // Apply filters (brightness, tone, eclipse) if needed
      if (brightnessValue != 0.0 || toneValue != 0.0 || eclipseFilterEnabled) {
        // Apply filters here
        // You can use image processing libraries like image or apply your own logic
        await applyFilters(picture);
      }

      // Send the modified picture to the API
      await sendPictureToApi(File(picture.path));
    } catch (e) {
      print('Error taking picture: $e');
    }
  }

  Future<void> applyFilters(XFile picture) async {
    List<int> imageBytes = await File(picture.path).readAsBytes();
    img.Image image = img.decodeImage(Uint8List.fromList(imageBytes))!;

    // Apply brightness and tone adjustments
    image = img.adjustColor(image,
        brightness: brightnessValue / 100.0, saturation: toneValue / 100.0);

    // Save the modified image
    File modifiedFile = File(picture.path.replaceAll('.jpg', '_modified.jpg'));
    modifiedFile.writeAsBytesSync(img.encodeJpg(image));
  }

  Future<void> sendPictureToApi(File pictureFile) async {
    try {
      var request = http.MultipartRequest(
          'POST', Uri.parse('http://192.168.225.68:8081/app-image'));
      request.files
          .add(await http.MultipartFile.fromPath("image", pictureFile.path));

      var response = await http.Client().send(request);

      if (response.statusCode == 200) {
        print('Picture sent successfully');
      } else {
        print('Failed to send picture. Status code: ${response.statusCode}');
      }
    } catch (e) {
      print('Error sending picture to API: $e');
    }
  }
}
