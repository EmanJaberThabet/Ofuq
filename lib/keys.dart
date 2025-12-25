import 'package:flutter/material.dart';
import 'singin.dart';
 // الشاشة التي سننتقل إليها

class KeysScreen extends StatelessWidget {
  final TextEditingController c1 = TextEditingController();
  final TextEditingController c2 = TextEditingController();
  final TextEditingController c3 = TextEditingController();
  final TextEditingController c4 = TextEditingController();
  final TextEditingController nameController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          // الصورة الأولى أعلى الشاشة
          Image.asset(
            "images/keys1.jpeg",
            width: double.infinity,
            height: 300,
            fit: BoxFit.cover,
          ),

          // باقي الصفحة: صورة خلفية + عناصر فوقها
          Expanded(
            child: Container(
              width: double.infinity,
              decoration: BoxDecoration(
                image: DecorationImage(
                  image: AssetImage("images/background.jpeg"),
                  fit: BoxFit.cover,
                  
                ),
              ),
              child: Column (
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // 4 صناديق الإدخال
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      _buildBox(c1),
                      SizedBox(width: 10),
                      _buildBox(c2),
                      SizedBox(width: 10),
                      _buildBox(c3),
                      SizedBox(width: 10),
                      _buildBox(c4),
                    ],
                  ),

                  SizedBox(height: 40),

                  // زر "تمت المهمة"
                  GestureDetector(
                    onTap: () {
                      String childName = nameController.text;
                      // هنا نجمع الرقم السري من الصناديق الأربعة
                      String pin = c1.text + c2.text + c3.text + c4.text;

                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) =>
                              SignInScreen(childName: childName ,pin: pin, ),
                        ),
                      );
                    },
                    child: Container(
                      width: 300,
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
                          "تمت المهمة",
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
        ],
      ),
    );
  }

  // صندوق إدخال رقم واحد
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
