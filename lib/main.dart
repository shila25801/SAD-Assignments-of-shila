import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: DigitalIDCard(),
    );
  }
}

class DigitalIDCard extends StatelessWidget {
  const DigitalIDCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          SizedBox(height: 40),

          Container(
            width: double.infinity,
            padding: EdgeInsets.symmetric(vertical: 16),
            color: Colors.blueGrey[400],
            child: Text(
              'Digital ID Card',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Colors.white,
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),

          Expanded(
            child: Center(
              child: Card(
                color: Colors.grey[200],
                elevation: 6, // ✅ bottom shadow থাকবে
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Container(
                  width: 470,
                  padding: EdgeInsets.symmetric(
                    vertical: 20,
                    horizontal: 16,
                  ),

                  // ✅ LEFT & RIGHT soft line added here
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                    border: Border(
                      left: BorderSide(
                        color: Colors.black.withOpacity(0.12),
                        width: 1,
                      ),
                      right: BorderSide(
                        color: Colors.black.withOpacity(0.12),
                        width: 1,
                      ),
                    ),
                  ),

                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Center(
                        child: CircleAvatar(
                          radius: 64,
                          backgroundColor: Colors.white,
                          child: CircleAvatar(
                            radius: 48,
                            backgroundImage:
                            AssetImage('image/images1.png'),
                          ),
                        ),
                      ),
                      SizedBox(height: 12),

                      Center(
                        child: Text(
                          'Shila Boiragy',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      SizedBox(height: 4),

                      Center(
                        child: Text(
                          'Batch: 62, Department of CSE',
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.black87,
                          ),
                        ),
                      ),

                      Divider(height: 30),
                      SizedBox(height: 10),

                      infoRow(Icons.perm_identity, 'ID',
                          '0182320012101117'),
                      SizedBox(height: 17),
                      infoRow(Icons.email, 'Email',
                          'shilaboiragy25801@gmail.com'),
                      SizedBox(height: 17),
                      infoRow(Icons.phone, 'Phone',
                          '+8801605911983'),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  static Widget infoRow(
      IconData icon, String label, String value) {
    return Row(
      children: [
        Icon(icon, color: Colors.black),
        SizedBox(width: 12),
        Expanded(
          child: RichText(
            text: TextSpan(
              style: TextStyle(fontSize: 16),
              children: [
                TextSpan(
                  text: '$label : ',
                  style: TextStyle(
                    color: Colors.black,
                  ),
                ),
                TextSpan(
                  text: value,
                  style: TextStyle(
                    color: Colors.black,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}