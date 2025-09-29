import 'package:flutter/material.dart';

class UserProfile {
  final String jwtToken;
  final String email;
  final int role;
  final String country;
  final String firstName;
  final String lastName;
  final String city;
  final String phoneNo;
  final String postalCode;

  UserProfile({
    required this.jwtToken,
    required this.email,
    required this.role,
    required this.country,
    required this.firstName,
    required this.lastName,
    required this.city,
    required this.phoneNo,
    required this.postalCode,
  });

  factory UserProfile.fromJson(Map<String, dynamic> json,
      {required String jwtToken}) {
    return UserProfile(
      jwtToken: jwtToken,
      email: json['email'] as String,
      role: json['role'] as int,
      country: json['country'] as String,
      firstName: json['firstName'] as String,
      lastName: json['lastName'] as String,
      city: json['city'] as String,
      phoneNo: json['phoneNo'] as String,
      postalCode: json['postalCode'] as String,
    );
  }

  String getRoleName() {
    switch (role) {
      case 0:
        return 'Viewer';
      case 1:
        return 'Buyer';
      case 2:
        return 'Seller';
      case 3:
        return 'Custom Officer';
      default:
        return 'Unknown Role';
    }
  }
}

class UserProfileScreen extends StatelessWidget {
  final UserProfile userProfile;

  UserProfileScreen({required this.userProfile});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('User Profile'),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildProfileHeader(),
            SizedBox(height: 16.0),
            _buildProfileInfo('First Name', userProfile.firstName),
            _buildProfileInfo('Last Name', userProfile.lastName),
            _buildProfileInfo('Country', userProfile.country),
            _buildProfileInfo('City', userProfile.city),
            _buildProfileInfo('User Role', userProfile.getRoleName()),
            _buildProfileInfo('Email', userProfile.email),
            _buildProfileInfo('Phone No', userProfile.phoneNo),
            _buildProfileInfo('Postal Code', userProfile.postalCode),
          ],
        ),
      ),
    );
  }

  Widget _buildProfileHeader() {
    return Center(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CircleAvatar(
            radius: 70.0,
            backgroundImage: AssetImage('assets/images/profile.png'),
          ),
          SizedBox(height: 16.0),
          Text(
            '${userProfile.firstName} ${userProfile.lastName}',
            style: TextStyle(
              fontSize: 24.0,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProfileInfo(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: 18.0,
              color: Color.fromARGB(255, 96, 25, 153),
            ),
          ),
          SizedBox(height: 4.0),
          Text(
            value,
            style: TextStyle(
              fontSize: 20.0,
              color: Colors.black87,
            ),
          ),
          Divider(
            color: Colors.grey,
            height: 20.0,
          ),
        ],
      ),
    );
  }
}
