import 'package:flutter/material.dart';

class AboutUsPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('About Us'),
        leading: IconButton(
          icon: Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ),
      body: Container(
        decoration: BoxDecoration(
          border: Border.all(color: Colors.black, width: 2.0),
        ),
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                // Company Logo
                Container(
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color:
                            Color.fromARGB(255, 218, 137, 255).withOpacity(0.5),
                        spreadRadius: 2,
                        blurRadius: 5,
                        offset: Offset(0, 3),
                      ),
                    ],
                  ),
                  child: ClipOval(
                    child: Image.asset(
                      'assets/images/Capture.PNG',
                      width: 120.0,
                      height: 120.0,
                    ),
                  ),
                ),

                SizedBox(height: 20.0),

                // About Us Text
                Text(
                  "Welcome to Gemzon, your trusted source for exquisite gemstones. We are a grand company dedicated to providing the finest gemstones from around the world. Founded by Sir Shoab, Care (Pvt) Ltd, Abdul Moeez Hassan, Syed Afraz Shah, Amna Ahmad, and Abdul Aleem Abbasi, Gemzon has become a symbol of excellence in the gemstone industry.\n\nOur passion for quality and authenticity sets us apart. At Gemzon, we believe in the beauty and rarity of each gemstone. Our collection is curated with precision, ensuring that every piece reflects the magnificence of nature's creations.\n\nThank you for choosing Gemzon. Discover the world of gemstones with us.",
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 18.0,
                    fontWeight: FontWeight.normal,
                  ),
                  textAlign: TextAlign.justify,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
