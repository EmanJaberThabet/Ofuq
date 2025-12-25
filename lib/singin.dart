import 'package:flutter/material.dart';
import 'package:flutter_application_1/home.dart';


class SignInScreen extends StatefulWidget {
  final String childName;
  final String pin; // ← لازم يكون نفس الاسم هنا

  const SignInScreen({Key? key, required this.childName, required this.pin})
    : super(key: key);

  @override
  _SignInScreenState createState() => _SignInScreenState();
}

class _SignInScreenState extends State<SignInScreen> {
  final List<TextEditingController> _controllers = List.generate(
    4,
    (_) => TextEditingController(),
  );

  @override
  void dispose() {
    _controllers.forEach((c) => c.dispose());
    super.dispose();
  }

  void checkPin() {
    String enteredPin = _controllers.map((c) => c.text).join();
    if (enteredPin == widget.pin) {
      print("الرقم صحيح!");
      // هنا ممكن تنقل للصفحة الرئيسية
    } else {
      print("الرقم خاطئ!");
      // هنا ممكن تعرض رسالة خطأ للمستخدم
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white, // لون الخلفية
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 40),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // الصورة
              Image.asset('images/signin.jpeg', width: 200, height: 250),
              SizedBox(height: 20),

              // النص الترحيبي مع اسم الطفل
              Text(
                "مرحبا بك يا ${widget.childName}",
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 90),

              // نص ادخل مفتاحك السري
              Text(
                "ادخل مفتاحك السري",
                style: TextStyle(color: Colors.black, fontSize: 18),
              ),
              SizedBox(height: 16),

              // الصفوف لأربع صناديق الرقم السري

              // 4 صناديق الإدخال
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(
                  4,
                  (index) => Padding(
                    padding: EdgeInsets.symmetric(horizontal: 5),
                    child: _buildBox(_controllers[index]),
                  ),
                ),
              ),

              SizedBox(height: 30),

              // زر الدخول
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  padding: EdgeInsets.zero, // مهم جداً
                  backgroundColor: Colors.transparent, // شيل خلفية الزر
                  shadowColor: Colors.transparent, // شيل الظل
                ),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => HomeScreen(childName: 'childName',)),
                  );
                  // هنا تضيفي ما بيصير عند الضغط على الزر
                },
                child: Container(
                  //
                  width: double.infinity,
                  height: 60,

                  padding: EdgeInsets.symmetric(vertical: 16),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(15),
                    gradient: LinearGradient(
                      colors: [
                        Color(0xFFB388FF), // موف فاتح
                        Color(0xFF7C4DFF), // موف أغمق
                      ],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                  ),
                  child: Center(
                    child: Text(
                      "دخول",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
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

  Widget _buildBox(TextEditingController controller) {
    return Container(
      width: 60,
      height: 60,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFF9C27B0), Color(0xFFE1BEE7)],
        ),
        borderRadius: BorderRadius.circular(15),
      ),
      child: TextField(
        controller: controller,
        textAlign: TextAlign.center,
        keyboardType: TextInputType.number,
        maxLength: 1,
        style: TextStyle(fontSize: 28, color: Colors.white),
        decoration: InputDecoration(counterText: "", border: InputBorder.none),
      ),
    );
  }
}
