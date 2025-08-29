import 'dart:async';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
//import 'package:vitapulse/menu.dart';

class EmergencyPage extends StatefulWidget {
  const EmergencyPage({super.key});

  @override
  State<EmergencyPage> createState() => _EmergencyPageState();
}

class _EmergencyPageState extends State<EmergencyPage> {
  int _countdown = 5;
  Timer? _timer;
  bool _isBlinking = false;

  @override
  void initState() {
    super.initState();
    _startCountdown();
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void _startCountdown() {
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_countdown == 0) {
        _timer?.cancel();
        _startBlinking();
        _makePhoneCall();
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

  void _makePhoneCall() async {
    const String phoneNumber = 'tel:1669';
    if (await canLaunchUrl(Uri.parse(phoneNumber))) {
      await launchUrl(Uri.parse(phoneNumber));
    } else {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('ไม่สามารถเปิดแอปโทรศัพท์ได้')),
        );
      }
    }
    if (mounted) {
      Navigator.pushReplacementNamed(context, '/menu');
    }
  }

  void _cancelCall() {
    _timer?.cancel();
    Navigator.pushReplacementNamed(context, '/menu');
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
                fontSize: 55,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 50),

            // Display the phone icon or the countdown number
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
                child: _countdown > 0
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
                          if (_isBlinking)
                            Icon(
                              Icons.phone,
                              size: 80,
                              color: Colors.red.shade700,
                            ),
                          if (!_isBlinking)
                            Icon(
                              Icons.phone,
                              size: 80,
                              color: Colors.transparent,
                            ),
                        ],
                      ),
              ),
            ),
            const SizedBox(height: 30),

            const Text(
              'เราจะโทรหาบริการฉุกเฉิน เมื่อสิ้นสุดการนับถอยหลัง',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 19, color: Colors.white),
            ),
            const SizedBox(height: 80),

            IconButton(
              onPressed: _cancelCall,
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
