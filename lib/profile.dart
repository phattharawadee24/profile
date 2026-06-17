import 'package:flutter/material.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // รูปภาพครึ่งบน
            SizedBox(
              width: double.infinity,
              height: 300,
              child: Image.asset(
                'assets/phattharawadee.jpg',
                fit: BoxFit.cover,
                alignment: const Alignment(
                  0.5,
                  0,
                ), 
              ),
            ),

            // ส่วนข้อมูล
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Phattharawadee Sangaeekaew', // 👈 แก้ชื่อตรงนี้
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            SizedBox(height: 4),
                            Text(
                              'ภัทรวดี สังสีแก้ว', // 👈 แก้ตำแหน่งตรงนี้
                              style: TextStyle(
                                fontSize: 15,
                                color: Color.fromARGB(255, 0, 0, 0),
                              ),
                            ),
                            Text(
                              'Age: 21', // 👈 แก้อายุตรงนี้
                              style: TextStyle(
                                fontSize: 15,
                                color: Color.fromARGB(255, 0, 0, 0),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const Icon(Icons.star, color: Colors.red, size: 36),
                    ],
                  ),

                  const SizedBox(height: 20),

                  // ปุ่ม Social / Email / Share
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      _buildActionButton(Icons.facebook, 'Social', Colors.blue),
                      _buildActionButton(Icons.email, 'Email', Colors.blue),
                      _buildActionButton(Icons.share, 'Share', Colors.blue),
                    ],
                  ),

                  const Divider(height: 32),

                  const Text(
                    'นักศึกษาสาขาวิทยาการคอมพิวเตอร์ชั้นปีที่3'
                    'คณะศิลปศาสตร์และวิทยาศาสตร์',
                    style: TextStyle(fontSize: 15, height: 1.6),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildActionButton(IconData icon, String label, Color color) {
    return Column(
      children: [
        CircleAvatar(
          backgroundColor: color,
          radius: 28,
          child: Icon(
            icon,
            color: const Color.fromARGB(255, 255, 255, 255),
            size: 26,
          ),
        ),
        const SizedBox(height: 6),
        Text(label, style: TextStyle(color: color, fontSize: 14)),
      ],
    );
  }
}
