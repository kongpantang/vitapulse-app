import 'dart:async'; // Import เพื่อใช้ Timer
import 'package:flutter/material.dart';

class EmergencyPage extends StatefulWidget {
  const EmergencyPage({super.key});

  @override
  State<EmergencyPage> createState() => _EmergencyPageState();
}

class _EmergencyPageState extends State<EmergencyPage> {
  int _countdown = 5;
  Timer? _timer;
  bool _isBlinking = false;
  bool _showPhoneIcon = false;

  @override
  void initState() {
    super.initState();
    _startCountdown();
  }

  @override
  void dispose() {
    _timer?.cancel(); // ยกเลิก Timer เมื่อออกจากหน้านี้
    super.dispose();
  }

  void _startCountdown() {
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_countdown == 0) {
        _timer?.cancel();
        setState(() {
          _showPhoneIcon = true;
        });
        _startBlinking();
      } else {
        setState(() {
          _countdown--;
        });
      }
    });
  }

  void _startBlinking() {
    _timer = Timer.periodic(const Duration(milliseconds: 500), (timer) {
      setState(() {
        _isBlinking = !_isBlinking;
      });
    });
  }

  void _cancelAction() {
    _timer?.cancel(); // ยกเลิก Timer
    Navigator.pushReplacementNamed(context, '/menu'); // กลับไปหน้า MenuPage
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.red.shade700,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            const Text(
              'SOS ฉุกเฉิน',
              style: TextStyle(
                fontSize: 50,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 50),

            // แสดงผล icon หรือตัวเลขนับถอยหลัง
            Container(
              width: 150,
              height: 150,
              decoration: BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
                border: Border.all(color: Colors.white, width: 2),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.2),
                    blurRadius: 10,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),
              child: Center(
                child: !_showPhoneIcon
                    ? Text(
                        '$_countdown',
                        style: TextStyle(
                          fontSize: 80,
                          fontWeight: FontWeight.bold,
                          color: Colors.red.shade700,
                        ),
                      )
                    : Stack(
                        alignment: Alignment.center,
                        children: [
                          AnimatedOpacity(
                            opacity: _isBlinking ? 1.0 : 0.2,
                            duration: const Duration(milliseconds: 500),
                            child: Icon(
                              Icons.phone,
                              size: 80,
                              color: Colors.red.shade700,
                            ),
                          ),
                        ],
                      ),
              ),
            ),
            const SizedBox(height: 30),

            const Text(
              'เรากำลังเตรียมโทรหาบริการฉุกเฉิน...',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 20, color: Colors.white),
            ),
            const SizedBox(height: 80),

            IconButton(
              onPressed: _cancelAction,
              icon: Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.1),
                      blurRadius: 5,
                      offset: const Offset(0, 3),
                    ),
                  ],
                ),
                child: Icon(Icons.close, size: 50, color: Colors.red.shade700),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
