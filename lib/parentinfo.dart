import 'package:flutter/material.dart';

class ParentInfoScreen extends StatelessWidget {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            // crossAxisAlignment: CrossAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              // صورة العائلة
              Image.asset(
                'images/parentinfo.jpeg', // غيري مسار الصورة حسب مكانها عندك
                width: 400,
                height: 250,
                fit: BoxFit.cover,
              ),

              SizedBox(height: 10),
              Text(
                'بيانات ولي الأمر',
                textAlign: TextAlign.right,
                style: TextStyle(fontSize: 30, fontWeight: FontWeight.w100),
              ),
              SizedBox(height: 20),

              // صناديق الإدخال
              buildTextField(nameController, 'الاسم'),
              SizedBox(height: 15),
              buildTextField(emailController, 'البريد الإلكتروني'),
              SizedBox(height: 15),
              buildTextField(phoneController, 'رقم الجوال'),
              SizedBox(height: 15),
              buildTextField(
                passwordController,
                'كلمة المرور',
                obscureText: true,
              ),
              SizedBox(height: 30),

              Container(
                width: 300,
                padding: EdgeInsets.symmetric(vertical: 16),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(15),
                  gradient: LinearGradient(
                    colors: [
                      Color.fromARGB(255, 200, 172, 249), // موف فاتح
                      Color(0xFF7C4DFF), // موف أغمق
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
                child: Center(
                  child: Text(
                    "تسجيل ",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // دالة لتسهيل إنشاء صناديق الإدخال
  Widget buildTextField(
    TextEditingController controller,
    String hintText, {
    bool obscureText = false,
  }) {
    return TextField(
      controller: controller,
      textAlign: TextAlign.right,
      obscureText: obscureText,
      decoration: InputDecoration(
        filled: true,
        fillColor: const Color.fromARGB(
          255,
          207,
          233,
          245,
        ), // اللون الأزرق السماوي
        hintText: hintText,
        hintStyle: TextStyle(color: Colors.black),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
        contentPadding: EdgeInsets.symmetric(vertical: 16, horizontal: 20),
      ),
      style: TextStyle(color: Colors.black),
    );
  }
}
