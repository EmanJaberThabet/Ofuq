import 'package:flutter/material.dart';
import 'welcome2.dart';

class WelcomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.center,

          children: [
            Image.asset('images/welcome1.jpeg', width: 400, height: 400),

            SizedBox(height: 20),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _buildDot(Colors.redAccent), // الدائرة الحالية
                SizedBox(width: 8),
                _buildDot(Colors.indigo),
                SizedBox(width: 8),
              ],
            ),
            SizedBox(height: 30),
            Text(
              " !أهلاً بك أيهاالبطل",
              style: TextStyle(
                fontSize: 24,
                // fontWeight: FontWeight.w300,
                color: Colors.black,
              ),
            ),
            Text(
              "هيا نبدأ رحلة الرسم و المرح في أفق",
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.w300,
                color: Colors.black,
              ),
            ),
            SizedBox(height: 40),

            GestureDetector(
  onTap: () {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => Welcome2Screen()),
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
        "التالي",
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
    );
  }

  Widget _buildDot(Color color) {
    return Container(
      width: 12,
      height: 12,
      decoration: BoxDecoration(color: color, shape: BoxShape.circle),
    );
  }
}
