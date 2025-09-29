import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class GalleryPage extends StatefulWidget {
  final String jwtToken;

  GalleryPage({required this.jwtToken});

  @override
  _GalleryPageState createState() => _GalleryPageState();
}

class _GalleryPageState extends State<GalleryPage> {
  List<Map<String, dynamic>> imagesTab1 = [];
  List<Map<String, dynamic>> imagesTab2 = [];
  int _selectedTabIndex = 0;

  @override
  void initState() {
    super.initState();
    _fetchImages(); // Fetch images when the page is initialized
  }

  // Function to fetch images using the provided API endpoint
  Future<void> _fetchImages() async {
    try {
      await _fetchImagesForTab1();
      await _fetchImagesForTab2();
    } catch (error) {
      // Handle error
      print('Error fetching images: $error');
    }
  }

  Future<void> _fetchImagesForTab1() async {
    final response = await http.get(
      Uri.parse('http://192.168.225.68:8081/get-testing'),
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer ${widget.jwtToken}',
      },
    );

    if (response.statusCode == 200) {
      final List<dynamic> jsonResponse = json.decode(response.body);
      setState(() {
        imagesTab1 = List<Map<String, dynamic>>.from(jsonResponse.reversed);
      });
    } else {
      // Handle error
      print('Failed to fetch images for Tab 1: ${response.statusCode}');
      print('Response body: ${response.body}');
    }
  }

  Future<void> _fetchImagesForTab2() async {
    final response = await http.get(
      Uri.parse('http://192.168.225.68:8081/get-images'),
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer ${widget.jwtToken}',
      },
    );

    if (response.statusCode == 200) {
      final List<dynamic> jsonResponse = json.decode(response.body);
      setState(() {
        imagesTab2 = List<Map<String, dynamic>>.from(jsonResponse.reversed);
      });
    } else {
      // Handle error
      print('Failed to fetch images for Tab 2: ${response.statusCode}');
      print('Response body: ${response.body}');
    }
  }

  void _onImageTap(String imageData) {
    // Handle image tap, e.g., navigate to a new screen or show a dialog
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          content: Image.memory(
            base64Decode(imageData),
            fit: BoxFit.contain,
          ),
        );
      },
    );
  }

  Widget _buildImageGrid() {
    final List<Map<String, dynamic>> currentImages =
        _selectedTabIndex == 0 ? imagesTab1 : imagesTab2;

    return currentImages.isEmpty
        ? Center(
            child: Text('No images available.'),
          )
        : GridView.builder(
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3, // Number of columns in the grid
              crossAxisSpacing: 4.0,
              mainAxisSpacing: 4.0,
            ),
            itemCount: currentImages.length,
            itemBuilder: (context, index) {
              final imageData = currentImages[index]["imageData"].toString();
              return GestureDetector(
                onTap: () {
                  _onImageTap(imageData);
                },
                child: Container(
                  decoration: BoxDecoration(
                    border: Border.all(
                      color: const Color.fromARGB(
                          255, 0, 0, 0), // Set the border color to white
                      width: 3.0, // Set the border width
                    ),
                  ),
                  child: Image.memory(
                    base64Decode(imageData),
                    fit: BoxFit.cover,
                  ),
                ),
              );
            },
          );
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: Text('Gallery'),
          bottom: TabBar(
            tabs: [
              Tab(text: 'Testing'),
              Tab(text: 'Gem Images'),
            ],
            onTap: (index) {
              setState(() {
                _selectedTabIndex = index;
              });
            },
          ),
        ),
        body: _buildImageGrid(),
      ),
    );
  }
}
