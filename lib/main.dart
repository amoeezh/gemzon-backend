import 'package:flutter/material.dart';
import 'package:camera/camera.dart';
import 'package:gemzon/camera.dart';
import 'package:gemzon/login.dart';

// import 'package:http/http.dart' as http;
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  cameras = await availableCameras();
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: LoginPage(),
    );
  }
}
