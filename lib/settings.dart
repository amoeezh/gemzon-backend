import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:gemzon/login.dart';
import 'package:gemzon/profile.dart';

class SettingsPage extends StatefulWidget {
  final String jwtToken;

  SettingsPage({Key? key, required this.jwtToken}) : super(key: key);

  @override
  _SettingsPageState createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  bool isDarkModeEnabled = false;
  double brightnessValue = 0.5;
  String username = ''; // Add a variable to store the username

  @override
  void initState() {
    super.initState();
    _fetchUsername(); // Fetch the username when the page is initialized
  }

  // Function to fetch the username using the provided API endpoint
  Future<void> _fetchUsername() async {
    try {
      final response = await http.get(
        Uri.parse('http://192.168.225.68:8081/get-username'),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer ${widget.jwtToken}',
        },
      );

      if (response.statusCode == 200) {
        print('Username response: ${response.body}');
        setState(() {
          username = response.body;
        });
      } else {
        // Handle error
        print('Failed to fetch username: ${response.statusCode}');
        print('Response body: ${response.body}');
      }
    } catch (error) {
      // Handle error
      print('Error fetching username: $error');
    }
  }

  void navigateToUserProfileScreen(
      BuildContext context, UserProfile userProfile) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => UserProfileScreen(userProfile: userProfile),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Settings'),
        actions: [
          IconButton(
            icon: Icon(Icons.person),
            onPressed: () {
              // Implement functionality for the profile button
            },
          ),
        ],
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              CircleAvatar(
                radius: 70.0,
                backgroundImage: AssetImage('assets/images/profile.png'),
              ),
              SizedBox(height: 16.0),
              Text(
                username.isNotEmpty ? username : 'Loading...',
                style: TextStyle(
                  fontSize: 18.0,
                  fontWeight: FontWeight.bold,
                ),
              ),

              SizedBox(height: 16.0),
              Text(
                'General Settings',
                style: TextStyle(
                  fontSize: 20.0,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 16.0),
              ListTile(
                title: Text('My Profile'),
                onTap: () async {
                  try {
                    // Call the API to get the user profile data
                    final response = await http.get(
                      Uri.parse('http://192.168.225.68:8081/get-profile'),
                      headers: {
                        'Content-Type': 'application/json',
                        'Authorization': 'Bearer ${widget.jwtToken}',
                      },
                    );

                    if (response.statusCode == 200) {
                      // Parse the JSON response
                      final Map<String, dynamic> profileJson =
                          json.decode(response.body);

                      // Create a UserProfile instance with the received JWT token
                      final userProfile = UserProfile.fromJson(profileJson,
                          jwtToken: widget.jwtToken);

                      // Delay the navigation to avoid 'BuildContext' error
                      Future.delayed(Duration.zero, () {
                        navigateToUserProfileScreen(context, userProfile);
                      });
                    } else {
                      // Handle the case when the API call fails
                      print('Error fetching user profile');
                      // Show an error message or handle it as needed
                    }
                  } catch (e) {
                    // Handle exceptions or errors during the API call
                    print('Exception during API call: $e');
                    // Show an error message or handle it as needed
                  }
                },
              ),

              SizedBox(height: 16.0),

              ListTile(
                title: Text('Dark Mode'),
                trailing: SizedBox(
                  width: 100.0,
                  child: Switch(
                    value: isDarkModeEnabled,
                    onChanged: (bool value) {
                      setState(() {
                        isDarkModeEnabled = value;
                        // Implement dark mode change logic here
                      });
                    },
                  ),
                ),
              ),
              ListTile(
                title: Text('Brightness'),
                trailing: SizedBox(
                  width: 100.0,
                  child: Slider(
                    value: brightnessValue,
                    onChanged: (double value) {
                      setState(() {
                        brightnessValue = value;
                        // Implement brightness change logic here
                      });
                    },
                  ),
                ),
              ),
              // Add more settings as needed

              SizedBox(height: 32.0),

              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    showDialog(
                      context: context,
                      builder: (BuildContext context) {
                        return AlertDialog(
                          title: Text('Thank You!'),
                          content: Text('Thanks for visiting us!'),
                          actions: [
                            TextButton(
                              onPressed: () {
                                Navigator.of(context).pop(); // Close the dialog
                                // Implement sign-out logic here
                                // For now, navigate to the login screen
                                Navigator.pushReplacement(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => LoginPage(),
                                  ),
                                );
                              },
                              child: Text('OK'),
                            ),
                          ],
                        );
                      },
                    );
                  },
                  style: ElevatedButton.styleFrom(
                      // primary: Colors.red, // Set the button color to red
                      ),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 16.0),
                    child: Text(
                      'Sign Out',
                      style: TextStyle(fontSize: 18.0, color: Colors.white),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
