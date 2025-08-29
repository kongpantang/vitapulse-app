import 'package:flutter/material.dart';

class WelcomePage extends StatelessWidget {
  const WelcomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      body: Stack(
        children: <Widget>[
          // 1. รูปภาพพื้นหลัง uxuimenu.png
          Positioned.fill(
            child: Image.asset(
              'assets/images/uxuiwelcomenew.png',
              fit: BoxFit.fitWidth,
              alignment: const Alignment(0, -1),
            ),
          ),

          // 2. ปุ่ม "เริ่มต้นใช้งาน"
          Align(
            alignment: Alignment.bottomCenter,
            child: Padding(
              // ปรับระยะห่างจากขอบล่าง
              padding: EdgeInsets.only(bottom: screenHeight * 0.18),
              child: ElevatedButton(
                onPressed: () {
                  Navigator.of(context).pushReplacementNamed('/menu');
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color.fromARGB(255, 11, 94, 178),
                  foregroundColor: const Color.fromARGB(255, 255, 255, 255),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 100,
                    vertical: 22,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(40),
                  ),
                  elevation: 8,
                ),
                child: const Text(
                  'เริ่มต้นใช้งาน',
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
