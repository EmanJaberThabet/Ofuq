import 'package:flutter/material.dart';
import 'choice.dart';

class ChildLoginScreen extends StatelessWidget {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController ageController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.center,

          children: [
            Image.asset("images/childlogin.jpeg", width: 400, height: 400),

            SizedBox(height: 15),
            Text(
              "من هو بطلنا الجديد؟ ",
              style: TextStyle(
                fontSize: 24,
                // fontWeight: FontWeight.w300,
                color: Colors.brown,
              ),
            ),
            SizedBox(height: 15),

            Container(
              width: 300,
              decoration: BoxDecoration(
                border: Border.all(
                  color: Colors.brown, // لون الحد
                  width: 2,
                ),
                borderRadius: BorderRadius.circular(12),
              ),
              child: TextField(
                controller: nameController,
                decoration: InputDecoration(
                  // hintText: "اكتب اسمك هنا",
                  border: InputBorder.none,
                  contentPadding: EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 16,
                  ),
                ),
                style: TextStyle(fontSize: 18),
              ),
            ),
            SizedBox(height: 15),
            Text(
              "كم عمرك ؟ ",
              style: TextStyle(
                fontSize: 24,
                // fontWeight: FontWeight.w300,
                color: Colors.brown,
              ),
            ),
            SizedBox(height: 15),

            Container(
              width: 300,
              decoration: BoxDecoration(
                border: Border.all(
                  color: Colors.brown, // لون الحد
                  width: 2,
                ),
                borderRadius: BorderRadius.circular(12),
              ),
              child: TextField(
                controller: ageController,
                decoration: InputDecoration(
                  // hintText: "اكتب عمرك هنا",
                  border: InputBorder.none,
                  contentPadding: EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 16,
                  ),
                ),
                style: TextStyle(fontSize: 18),
              ),
            ),
            SizedBox(height: 15),
            GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => ChoiceScreen()),
                );
              },
              child: Container(
                width: 200,
                padding: EdgeInsets.symmetric(vertical: 16),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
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
}
