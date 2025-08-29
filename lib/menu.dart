import 'package:flutter/material.dart';

class MenuPage extends StatelessWidget {
  const MenuPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: <Widget>[
          // 1. พื้นหลังไล่สี Gradient
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Colors.white,
                  //Color.fromARGB(255, 113, 188, 241),
                  //Color.fromARGB(255, 5, 84, 141),
                ],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),
          ),

          // 2. รูปภาพ uxuimenu.png ด้านบนสุด
          Align(
            alignment: Alignment.topCenter,
            child: Image.asset(
              'assets/images/uxuimenu.png',
              width: 490,
              height: 810,
              fit: BoxFit.cover,
            ),
          ),

          // 3. เนื้อหาหลัก (ปุ่มต่างๆ)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 23.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: <Widget>[
                const Spacer(
                  flex: 3,
                ), // ใช้ Spacer แทน SizedBox เพื่อความยืดหยุ่น
                // ปุ่มที่ 1: วินิจฉัยโรคเบื้องต้น
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.pushNamed(context, '/diagnose');
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color.fromARGB(255, 255, 191, 0),
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 22),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(40),
                      ),
                      elevation: 5,
                    ),
                    child: const Text(
                      'วินิจฉัยโรคเบื้องต้น',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 20),

                // ปุ่มที่ 2: ประวัติการวินิจฉัยและคำแนะนำสุขภาพ
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.pushNamed(context, '/history');
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color.fromARGB(255, 5, 90, 176),
                      foregroundColor: const Color.fromARGB(255, 255, 255, 255),
                      padding: const EdgeInsets.symmetric(vertical: 22),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(40),
                      ),
                      elevation: 5,
                    ),
                    child: const Text(
                      'ประวัติการวินิจฉัยและคำแนะนำสุขภาพ',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 20),

                // ปุ่มที่ 3: โทรฉุกเฉิน
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.pushNamed(context, '/emergency');
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.red.shade700,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 22),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(40),
                      ),
                      elevation: 5,
                    ),
                    child: const Text(
                      'โทรฉุกเฉิน',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
                const Spacer(flex: 1),
              ],
            ),
          ),
        ],
      ),
      // เพิ่ม Bottom Navigation Bar ตรงนี้
      bottomNavigationBar: BottomNavigationBar(
        type:
            BottomNavigationBarType.fixed, // ทำให้ไอคอนมีสีเมื่อไม่ได้ถูกเลือก
        currentIndex: 0, // ตั้งค่าให้หน้าหลักเป็นหน้าเริ่มต้น
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(
            icon: Icon(Icons.home, color: Colors.blue), // ไอคอนหน้าหลัก
            label: 'หน้าหลัก',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.search, color: Colors.grey), // ไอคอนวินิจฉัย
            label: 'วินิจฉัย',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.history, color: Colors.grey), // ไอคอนประวัติ
            label: 'ประวัติ',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person, color: Colors.grey), // ไอคอนโปรไฟล์
            label: 'โปรไฟล์',
          ),
        ],
        onTap: (index) {
          // เพิ่มเงื่อนไขการนำทางตาม index ของไอคอนที่ถูกกด
          if (index == 0) {
            // หน้าหลัก
            Navigator.pushReplacementNamed(context, '/menu');
          } else if (index == 1) {
            // หน้าวินิจฉัย
            Navigator.pushReplacementNamed(context, '/diagnose');
          } else if (index == 2) {
            // หน้าประวัติ
            Navigator.pushReplacementNamed(context, '/history');
          } else if (index == 3) {
            // หน้าโปรไฟล์
            Navigator.pushReplacementNamed(context, '/profile');
          }
        },
      ),
    );
  }
}
