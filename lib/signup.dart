import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:gemzon/login.dart';
import 'dart:convert';

class SignupPage extends StatefulWidget {
  const SignupPage({Key? key}) : super(key: key);

  @override
  _SignupPageState createState() => _SignupPageState();
}

class _SignupPageState extends State<SignupPage> {
  TextEditingController _fullNameController = TextEditingController();
  TextEditingController _emailController = TextEditingController();
  TextEditingController _passwordController = TextEditingController();
  TextEditingController _phoneNoController = TextEditingController();
  TextEditingController _postalCodeController = TextEditingController();
  TextEditingController _cityController = TextEditingController();
  TextEditingController _countryController = TextEditingController();

  bool _isObscure = true;

  final _formKey = GlobalKey<FormState>();

  // Validation function for text fields
  String? validateField(String? value, String fieldName) {
    if (value == null || value.isEmpty) {
      return '$fieldName is required';
    }
    return null;
  }

  // Validation function for email
  String? validateEmail(String? value) {
    if (value == null || value.isEmpty) {
      return 'Email is required';
    } else if (!RegExp(r'\S+@\S+\.\S+').hasMatch(value)) {
      return 'Enter a valid email address';
    }
    return null;
  }

  // Validation function for password
  String? validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return 'Password is required';
    } else if (value.length < 6) {
      return 'Password must be at least 6 characters';
    }
    return null;
  }

  // Validation function for phone number
  String? validatePhoneNo(String? value) {
    if (value == null || value.isEmpty) {
      return 'Phone number is required';
    } else if (!RegExp(r'^[0-9]{10}$').hasMatch(value)) {
      return 'Enter a valid 10-digit phone number';
    }
    return null;
  }

  // Function to handle signup
  Future<void> _signUp() async {
    if (_formKey.currentState?.validate() ?? false) {
      final String apiUrl = 'http://192.168.225.68:8081/signup';

      final response = await http.post(
        Uri.parse(apiUrl),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'email': _emailController.text,
          'password': _passwordController.text,
          'firstName': _fullNameController.text.split(' ')[0],
          'lastName': _fullNameController.text.split(' ')[1],
          'phoneNo': _phoneNoController.text,
          'postalCode': _postalCodeController.text,
          'city': _cityController.text,
          'country': _countryController.text,
        }),
      );

      if (response.statusCode == 200) {
        // Successful signup, handle the response accordingly
        // For example, you might save the user token and navigate to the next screen
        print('Signup successful');
        // Navigate to the next screen or show a success message
      } else {
        // Failed signup, handle the error
        // You can show an error message to the user or take other appropriate actions
        print('Signup failed: ${response.statusCode}');
        print('Response body: ${response.body}');
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Container(
          height: MediaQuery.of(context).size.height,
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Form(
              key: _formKey,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Container(
                    width: 77,
                    height: 77,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.blue,
                    ),
                    child: ClipOval(
                      child: Image.asset(
                        'assets/images/Capture.PNG',
                        width: 77,
                        height: 77,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  SizedBox(height: 15),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        "Let's get you",
                        style: TextStyle(
                          color: Colors.black,
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          fontFamily: "Gilroy",
                        ),
                      ),
                      SizedBox(width: 6),
                      Text(
                        "started!",
                        style: TextStyle(
                          color: Colors.purple,
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          fontFamily: "Gilroy",
                        ),
                      ),
                    ],
                  ),
                  Text(
                    "Let's help create an account",
                    style: TextStyle(
                      color: const Color.fromRGBO(6, 24, 38, 0.7),
                      fontSize: 12,
                      fontFamily: "Gilroy",
                    ),
                  ),
                  SizedBox(height: 30),
                  Container(
                    width: MediaQuery.of(context).size.width / 1.12,
                    height: 50,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: Color.fromRGBO(6, 24, 38, 0.4),
                      ),
                    ),
                    child: TextFormField(
                      controller: _fullNameController,
                      decoration: InputDecoration(
                        hintText: "Enter Fullname",
                        hintStyle:
                            TextStyle(fontFamily: "Gilroy", fontSize: 16),
                        contentPadding: EdgeInsets.symmetric(horizontal: 16),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 25),
                  Container(
                    width: MediaQuery.of(context).size.width / 1.12,
                    height: 50,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: Color.fromRGBO(6, 24, 38, 0.4),
                      ),
                    ),
                    child: TextFormField(
                      controller: _emailController,
                      decoration: InputDecoration(
                        hintText: "Enter Email Address",
                        hintStyle:
                            TextStyle(fontFamily: "Gilroy", fontSize: 16),
                        contentPadding: EdgeInsets.symmetric(horizontal: 16),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 25),
                  Container(
                    width: MediaQuery.of(context).size.width / 1.12,
                    height: 50,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: Color.fromRGBO(6, 24, 38, 0.4),
                      ),
                    ),
                    child: TextFormField(
                      controller: _passwordController,
                      obscureText: _isObscure,
                      decoration: InputDecoration(
                        hintText: "Enter Password",
                        hintStyle:
                            TextStyle(fontFamily: "Gilroy", fontSize: 16),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide(
                            width: 2.0,
                            color: Color.fromRGBO(6, 24, 38, 0.4),
                          ),
                        ),
                        suffixIcon: IconButton(
                          onPressed: () {
                            setState(() {
                              _isObscure = !_isObscure;
                            });
                          },
                          icon: Icon(
                            _isObscure
                                ? Icons.visibility
                                : Icons.visibility_off,
                            color: Colors.grey,
                          ),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 25),
                  Container(
                    width: MediaQuery.of(context).size.width / 1.12,
                    height: 50,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: Color.fromRGBO(6, 24, 38, 0.4),
                      ),
                    ),
                    child: TextFormField(
                      controller: _phoneNoController,
                      decoration: InputDecoration(
                        hintText: "Enter Phone Number",
                        hintStyle:
                            TextStyle(fontFamily: "Gilroy", fontSize: 16),
                        contentPadding: EdgeInsets.symmetric(horizontal: 16),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 25),
                  Container(
                    width: MediaQuery.of(context).size.width / 1.12,
                    height: 50,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: Color.fromRGBO(6, 24, 38, 0.4),
                      ),
                    ),
                    child: TextFormField(
                      controller: _postalCodeController,
                      decoration: InputDecoration(
                        hintText: "Enter Postal Code",
                        hintStyle:
                            TextStyle(fontFamily: "Gilroy", fontSize: 16),
                        contentPadding: EdgeInsets.symmetric(horizontal: 16),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 25),
                  Container(
                    width: MediaQuery.of(context).size.width / 1.12,
                    height: 50,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: Color.fromRGBO(6, 24, 38, 0.4),
                      ),
                    ),
                    child: TextFormField(
                      controller: _cityController,
                      decoration: InputDecoration(
                        hintText: "Enter City",
                        hintStyle:
                            TextStyle(fontFamily: "Gilroy", fontSize: 16),
                        contentPadding: EdgeInsets.symmetric(horizontal: 16),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 25),
                  Container(
                    width: MediaQuery.of(context).size.width / 1.12,
                    height: 50,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: Color.fromRGBO(6, 24, 38, 0.4),
                      ),
                    ),
                    child: TextFormField(
                      controller: _countryController,
                      decoration: InputDecoration(
                        hintText: "Enter Country",
                        hintStyle:
                            TextStyle(fontFamily: "Gilroy", fontSize: 16),
                        contentPadding: EdgeInsets.symmetric(horizontal: 16),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 40),
                  Container(
                    width: MediaQuery.of(context).size.width / 1.12,
                    height: 56,
                    decoration: BoxDecoration(
                      color: Colors.purple,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: TextButton(
                      onPressed: () {
                        _signUp();
                      },
                      child: Center(
                        child: Text(
                          "Sign Up",
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                            fontFamily: "Gilroy",
                          ),
                        ),
                      ),
                    ),
                  ),
                  Expanded(child: Container()),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        "Already Have Account? ",
                        style: TextStyle(
                          fontFamily: "Poppins",
                          color: Colors.black,
                          fontSize: 16,
                        ),
                      ),
                      SizedBox(width: 1),
                      TextButton(
                        onPressed: () {
                          // Navigate to the login screen or perform other actions
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) => LoginPage()),
                          );
                        },
                        child: Text(
                          "Login",
                          style: TextStyle(
                            color: const Color.fromRGBO(45, 210, 255, 1),
                            fontFamily: "Poppins",
                            fontSize: 16,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
