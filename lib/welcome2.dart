import 'package:flutter/material.dart';
import 'parentinfo.dart';
import 'package:flutter_application_1/utils/colors.dart';
import 'package:flutter_svg/svg.dart';
import 'childlogin.dart';
import 'singin.dart';

class Welcome2Screen extends StatelessWidget {
  late final String childName;
  late final String pin;

  final TextEditingController nameController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.center,

          children: [
            Image.asset("images/welcome2.jpeg", width: 400, height: 400),

            SizedBox(height:5),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _buildDot(Colors.indigo), // الدائرة الحالية
                SizedBox(width: 8),
                _buildDot(Colors.redAccent),
                SizedBox(width: 8),
              ],
            ),
            SizedBox(height: 10),
            Text(
              "! مرحباًبك في أفق ",
              style: TextStyle(
                fontSize: 24,
                // fontWeight: FontWeight.w300,
                color: Colors.black,
              ),
            ),
            Text(
              " من أنت ؟ ",
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.w300,
                color: Colors.black,
              ),
            ),
            SizedBox(height: 10),

            GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => ChildLoginScreen()),
                );
              },
              child: Align(
                alignment: Alignment.centerRight,
                child: Container(
                  width: 300,
                  padding: EdgeInsets.symmetric(vertical: 16),

                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(15),
                    gradient: LinearGradient(
                      colors: [
                        ColorsApp().purbleLight, // موف فاتح
                        ColorsApp().purbleDark, // موف أغمق
                      ],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      SvgPicture.asset('images/hand-print.svg'),
                      Text(
                        "أنا طفل, هيا نبدأاللعب",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            SizedBox(height: 15),

            GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => ParentInfoScreen()),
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
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    SvgPicture.asset(
                      'images/parent.svg',
                      width: 35, // حجم الأيقونة
                      height: 35,
                    ),
                    Text(
                      "أنا أب , أم , مرب",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 5),
            TextButton(
              onPressed: () {
                String childName = nameController.text; //
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>
                        SignInScreen(childName: childName, pin: pin),
                  ),
                );
              },

              child: Text(
                "لدي حساب بالفعل",
                style: TextStyle(
                  color: Colors.blueGrey, // لون النص أسود عشان يظهر على الأبيض
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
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
