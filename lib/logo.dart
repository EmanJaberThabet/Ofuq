import 'package:flutter/material.dart';
import 'welcome1.dart';

class LogoScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    Future.delayed(Duration(seconds: 2), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => WelcomeScreen()),
      );
    });

    return Scaffold(
      body: SizedBox.expand(
        child: Image.asset(
          'images/logo.jpeg',
          fit: BoxFit.cover, // ← الصورة بتغطي كل الشاشة
        ),
      ),
    );
  }
}
