import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:gemzon/camera.dart';
import 'package:gemzon/seller.dart';
import 'package:gemzon/settings.dart';
import 'package:gemzon/aboutus.dart';
import 'package:gemzon/gallery.dart';
import 'package:gemzon/bluetooth.dart';

class HomePage extends StatelessWidget {
  final List<String> carouselImages = [
    'assets/images/Gem2.jpg',
    'assets/images/Gem3.png',
    'assets/images/Gem5.png',
    'assets/images/Gem6.png',
    'assets/images/Gem7.png',
    'assets/images/Gem8.png',
    'assets/images/Gem9.jpg',
    'assets/images/Gem10.png',
  ];

  final String jwtToken; // Added jwtToken parameter

  HomePage({Key? key, required this.jwtToken}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: Text('Gemzon'),
          bottom: TabBar(
            tabs: [
              Tab(text: 'Capture'),
              Tab(text: 'Explore'),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            _buildCaptureTab(context),
            _buildExploreTab(context),
          ],
        ),
        bottomNavigationBar: _buildBottomNavigationBar(context),
      ),
    );
  }

  // ... (Rest of the code remains unchanged)

  /// Widget to build the Capture tab, allowing users to discover exquisite gemstones.
  Widget _buildCaptureTab(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(
            'Test Your Gemstones With Us',
            style: TextStyle(
              fontSize: 24.0,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 16.0),
          _buildImageCarousel(),
          SizedBox(height: 16.0),
          ElevatedButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => CameraScreen()),
              );
            },
            style: ElevatedButton.styleFrom(
              padding: EdgeInsets.symmetric(vertical: 16.0, horizontal: 32.0),
              // primary: Colors.purple,
            ),
            child: Text(
              'Test Your Gem!',
              style: TextStyle(
                fontSize: 18.0,
                color: const Color.fromARGB(255, 255, 255, 255),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildImageCarousel() {
    return CarouselSlider(
      items: carouselImages.map((imagePath) {
        return Container(
          width: double.infinity,
          margin: EdgeInsets.symmetric(horizontal: 5.0),
          decoration: BoxDecoration(
            image: DecorationImage(
              image: AssetImage(imagePath),
              fit: BoxFit.cover,
            ),
          ),
        );
      }).toList(),
      options: CarouselOptions(
        height: 350.0,
        enlargeCenterPage: true,
        autoPlay: true,
        aspectRatio: 16 / 9,
        autoPlayCurve: Curves.fastOutSlowIn,
        enableInfiniteScroll: true,
        autoPlayAnimationDuration: Duration(milliseconds: 800),
        viewportFraction: 0.8,
      ),
    );
  }

  Widget _buildExploreTab(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(
            'Upload Gemstones Images',
            style: TextStyle(
              fontSize: 24.0,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 16.0),
          _buildImageCarousel(),
          SizedBox(height: 24.0),
          ElevatedButton(
            onPressed: () async {
              await Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => Seller()),
              );
            },
            style: ElevatedButton.styleFrom(
              padding: EdgeInsets.symmetric(vertical: 16.0, horizontal: 32.0),
              // primary: Colors.purple,
            ),
            child: Text(
              'Explore',
              style: TextStyle(
                fontSize: 18.0,
                color: Colors.white,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomNavigationBar(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.5),
            spreadRadius: 1,
            blurRadius: 3,
            offset: Offset(0, -1),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          IconButton(
            onPressed: () {
              // Handle gallery button click
              Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (context) => GalleryPage(jwtToken: jwtToken)),
              );
            },
            icon: Icon(Icons.photo),
            color: Colors.purple,
            tooltip: 'Gallery',
          ),
          IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => BluetoothScreen()),
              );
            },
            icon: Icon(Icons.bluetooth),
            color: Colors.purple,
            tooltip: 'Bluetooth',
          ),
          GestureDetector(
            onTap: () {
              // Handle central camera icon click
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => CameraScreen()),
              );
            },
            child: Container(
              width: 60,
              height: 60,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.purple,
              ),
              child: Icon(
                Icons.camera,
                size: 40,
                color: Colors.white,
              ),
            ),
          ),
          IconButton(
            onPressed: () {
              // Handle Settings button click
              // Navigate to Settings page
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => AboutUsPage()),
              );
            },
            icon: Icon(Icons.info),
            color: Colors.purple,
            tooltip: 'About Us',
          ),
          IconButton(
            onPressed: () {
              // Handle Settings button click
              // Navigate to Settings page
              Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (context) => SettingsPage(jwtToken: jwtToken)),
              );
            },
            icon: Icon(Icons.settings),
            color: Colors.purple,
            tooltip: 'Settings',
          ),
        ],
      ),
    );
  }
}
