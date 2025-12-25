
//main.dart

//
// import 'package:flutter/material.dart';
// import 'package:flutter_application_1/logo.dart';

// void main() {
//   runApp(MyAPP());
// }

// class MyAPP extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       home: LogoScreen(),
      
//     );
//   }
// }




//logo,dart

// import 'package:flutter/material.dart';
// import 'welcome1.dart';

// class LogoScreen extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     Future.delayed(Duration(seconds: 2), () {
//       Navigator.pushReplacement(
//         context,
//         MaterialPageRoute(builder: (context) => WelcomeScreen()),
//       );
//     });

//     return Scaffold(
//       body: SizedBox.expand(
//         child: Image.asset(
//           'images/logo.jpeg',
//           fit: BoxFit.cover, // ← الصورة بتغطي كل الشاشة
//         ),
//       ),
//     );
//   }
// }




// welcome1.dart

// import 'package:flutter/material.dart';
// import 'welcome2.dart';

// class WelcomeScreen extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.white,
//       body: SafeArea(
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.start,
//           crossAxisAlignment: CrossAxisAlignment.center,

//           children: [
//             Image.asset('images/welcome1.jpeg', width: 400, height: 400),

//             SizedBox(height: 20),

//             Row(
//               mainAxisAlignment: MainAxisAlignment.center,
//               children: [
//                 _buildDot(Colors.redAccent), // الدائرة الحالية
//                 SizedBox(width: 8),
//                 _buildDot(Colors.indigo),
//                 SizedBox(width: 8),
//               ],
//             ),
//             SizedBox(height: 30),
//             Text(
//               " !أهلاً بك أيهاالبطل",
//               style: TextStyle(
//                 fontSize: 24,
//                 // fontWeight: FontWeight.w300,
//                 color: Colors.black,
//               ),
//             ),
//             Text(
//               "هيا نبدأ رحلة الرسم و المرح في أفق",
//               style: TextStyle(
//                 fontSize: 24,
//                 fontWeight: FontWeight.w300,
//                 color: Colors.black,
//               ),
//             ),
//             SizedBox(height: 40),

//             GestureDetector(
//   onTap: () {
//     Navigator.push(
//       context,
//       MaterialPageRoute(builder: (context) => Welcome2Screen()),
//     );
//   },
//   child: Container(
//     width: 300,
//     padding: EdgeInsets.symmetric(vertical: 16),
//     decoration: BoxDecoration(
//       borderRadius: BorderRadius.circular(15),
//       gradient: LinearGradient(
//         colors: [
//           Color(0xFFB388FF), // موف فاتح
//           Color(0xFF7C4DFF), // موف أغمق
//         ],
//         begin: Alignment.topLeft,
//         end: Alignment.bottomRight,
//       ),
//     ),
//     child: Center(
//       child: Text(
//         "التالي",
//         style: TextStyle(
//           color: Colors.white,
//           fontSize: 20,
//           fontWeight: FontWeight.bold,
//         ),
//       ),
//     ),
//   ),
// ),


            
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _buildDot(Color color) {
//     return Container(
//       width: 12,
//       height: 12,
//       decoration: BoxDecoration(color: color, shape: BoxShape.circle),
//     );
//   }
// }




//welcome2.dart 


// import 'package:flutter/material.dart';
// import 'parentinfo.dart';
// import 'package:flutter_application_1/utils/colors.dart';
// import 'package:flutter_svg/svg.dart';
// import 'childlogin.dart';
// import 'singin.dart';

// class Welcome2Screen extends StatelessWidget {
//   late final String childName;
//   late final String pin;

//   final TextEditingController nameController = TextEditingController();
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.white,
//       body: SafeArea(
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.start,
//           crossAxisAlignment: CrossAxisAlignment.center,

//           children: [
//             Image.asset("images/welcome2.jpeg", width: 400, height: 400),

//             SizedBox(height: 10),

//             Row(
//               mainAxisAlignment: MainAxisAlignment.center,
//               children: [
//                 _buildDot(Colors.indigo), // الدائرة الحالية
//                 SizedBox(width: 8),
//                 _buildDot(Colors.redAccent),
//                 SizedBox(width: 8),
//               ],
//             ),
//             SizedBox(height: 10),
//             Text(
//               "! مرحباًبك في أفق ",
//               style: TextStyle(
//                 fontSize: 24,
//                 // fontWeight: FontWeight.w300,
//                 color: Colors.black,
//               ),
//             ),
//             Text(
//               " من أنت ؟ ",
//               style: TextStyle(
//                 fontSize: 24,
//                 fontWeight: FontWeight.w300,
//                 color: Colors.black,
//               ),
//             ),
//             SizedBox(height: 10),

//             GestureDetector(
//               onTap: () {
//                 Navigator.push(
//                   context,
//                   MaterialPageRoute(builder: (context) => ChildLoginScreen()),
//                 );
//               },
//               child: Align(
//                 alignment: Alignment.centerRight,
//                 child: Container(
//                   width: 300,
//                   padding: EdgeInsets.symmetric(vertical: 16),

//                   decoration: BoxDecoration(
//                     borderRadius: BorderRadius.circular(15),
//                     gradient: LinearGradient(
//                       colors: [
//                         ColorsApp().purbleLight, // موف فاتح
//                         ColorsApp().purbleDark, // موف أغمق
//                       ],
//                       begin: Alignment.topLeft,
//                       end: Alignment.bottomRight,
//                     ),
//                   ),
//                   child: Row(
//                     mainAxisAlignment: MainAxisAlignment.spaceAround,
//                     children: [
//                       SvgPicture.asset('images/hand-print.svg'),
//                       Text(
//                         "أنا طفل, هيا نبدأاللعب",
//                         style: TextStyle(
//                           color: Colors.white,
//                           fontSize: 20,
//                           fontWeight: FontWeight.bold,
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//               ),
//             ),
//             SizedBox(height: 25),

//             GestureDetector(
//               onTap: () {
//                 Navigator.push(
//                   context,
//                   MaterialPageRoute(builder: (context) => ParentInfoScreen()),
//                 );
//               },
//               child: Container(
//                 width: 300,
//                 padding: EdgeInsets.symmetric(vertical: 16),
//                 decoration: BoxDecoration(
//                   borderRadius: BorderRadius.circular(15),
//                   gradient: LinearGradient(
//                     colors: [
//                       Color(0xFFB388FF), // موف فاتح
//                       Color(0xFF7C4DFF), // موف أغمق
//                     ],
//                     begin: Alignment.topLeft,
//                     end: Alignment.bottomRight,
//                   ),
//                 ),
//                 child: Row(
//                   mainAxisAlignment: MainAxisAlignment.spaceAround,
//                   children: [
//                     SvgPicture.asset(
//                       'images/parent.svg',
//                       width: 35, // حجم الأيقونة
//                       height: 35,
//                     ),
//                     Text(
//                       "أنا أب , أم , مرب",
//                       style: TextStyle(
//                         color: Colors.white,
//                         fontSize: 20,
//                         fontWeight: FontWeight.bold,
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//             SizedBox(height: 15),
//             TextButton(
//               onPressed: () {
//                 String childName = nameController.text; //
//                 Navigator.push(
//                   context,
//                   MaterialPageRoute(
//                     builder: (context) =>
//                         SignInScreen(childName: childName, pin: pin),
//                   ),
//                 );
//               },

//               child: Text(
//                 "لدي حساب بالفعل",
//                 style: TextStyle(
//                   color: Colors.blueGrey, // لون النص أسود عشان يظهر على الأبيض
//                   fontSize: 16,
//                   fontWeight: FontWeight.bold,
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _buildDot(Color color) {
//     return Container(
//       width: 12,
//       height: 12,
//       decoration: BoxDecoration(color: color, shape: BoxShape.circle),
//     );
//   }
// }



//choice.dart


// import 'package:flutter/material.dart';
// import 'keys.dart';

// class ChoiceScreen extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.white,
//       body: SafeArea(
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.start,
//           crossAxisAlignment: CrossAxisAlignment.center,

//           children: [
//             Image.asset('images/choice.jpeg', width: 500, height: 500),

//             SizedBox(height: 60),

//             GestureDetector(
//               onTap: () {
//                 Navigator.push(
//                   context,
//                   MaterialPageRoute(builder: (context) => KeysScreen()),
//                 );
//               },
//               child: Container(
//                 width: 300,
//                 padding: EdgeInsets.symmetric(vertical: 16),
//                 decoration: BoxDecoration(
//                   borderRadius: BorderRadius.circular(15),
//                   gradient: LinearGradient(
//                     colors: [
//                       Color(0xFFB388FF), // موف فاتح
//                       Color(0xFF7C4DFF), // موف أغمق
//                     ],
//                     begin: Alignment.topLeft,
//                     end: Alignment.bottomRight,
//                   ),
//                 ),
//                 child: Center(
//                   child: Text(
//                     "اختر رفيقك",
//                     style: TextStyle(
//                       color: Colors.white,
//                       fontSize: 20,
//                       fontWeight: FontWeight.bold,
//                     ),
//                   ),
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }



//childlogin.dart



// import 'package:flutter/material.dart';
// import 'choice.dart';

// class ChildLoginScreen extends StatelessWidget {
//   final TextEditingController nameController = TextEditingController();
//   final TextEditingController ageController = TextEditingController();

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.white,
//       body: SafeArea(
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.start,
//           crossAxisAlignment: CrossAxisAlignment.center,

//           children: [
//             Image.asset("images/childlogin.jpeg", width: 400, height: 400),

//             SizedBox(height: 15),
//             Text(
//               "من هو بطلنا الجديد؟ ",
//               style: TextStyle(
//                 fontSize: 24,
//                 // fontWeight: FontWeight.w300,
//                 color: Colors.brown,
//               ),
//             ),
//             SizedBox(height: 15),

//             Container(
//               width: 300,
//               decoration: BoxDecoration(
//                 border: Border.all(
//                   color: Colors.brown, // لون الحد
//                   width: 2,
//                 ),
//                 borderRadius: BorderRadius.circular(12),
//               ),
//               child: TextField(
//                 controller: nameController,
//                 decoration: InputDecoration(
//                   // hintText: "اكتب اسمك هنا",
//                   border: InputBorder.none,
//                   contentPadding: EdgeInsets.symmetric(
//                     horizontal: 20,
//                     vertical: 16,
//                   ),
//                 ),
//                 style: TextStyle(fontSize: 18),
//               ),
//             ),
//             SizedBox(height: 15),
//             Text(
//               "كم عمرك ؟ ",
//               style: TextStyle(
//                 fontSize: 24,
//                 // fontWeight: FontWeight.w300,
//                 color: Colors.brown,
//               ),
//             ),
//             SizedBox(height: 15),

//             Container(
//               width: 300,
//               decoration: BoxDecoration(
//                 border: Border.all(
//                   color: Colors.brown, // لون الحد
//                   width: 2,
//                 ),
//                 borderRadius: BorderRadius.circular(12),
//               ),
//               child: TextField(
//                 controller: ageController,
//                 decoration: InputDecoration(
//                   // hintText: "اكتب عمرك هنا",
//                   border: InputBorder.none,
//                   contentPadding: EdgeInsets.symmetric(
//                     horizontal: 20,
//                     vertical: 16,
//                   ),
//                 ),
//                 style: TextStyle(fontSize: 18),
//               ),
//             ),
//             SizedBox(height: 15),
//             GestureDetector(
//               onTap: () {
//                 Navigator.push(
//                   context,
//                   MaterialPageRoute(builder: (context) => ChoiceScreen()),
//                 );
//               },
//               child: Container(
//                 width: 200,
//                 padding: EdgeInsets.symmetric(vertical: 16),
//                 decoration: BoxDecoration(
//                   borderRadius: BorderRadius.circular(10),
//                   gradient: LinearGradient(
//                     colors: [
//                       Color(0xFFB388FF), // موف فاتح
//                       Color(0xFF7C4DFF), // موف أغمق
//                     ],
//                     begin: Alignment.topLeft,
//                     end: Alignment.bottomRight,
//                   ),
//                 ),
//                 child: Center(
//                   child: Text(
//                     "التالي",
//                     style: TextStyle(
//                       color: Colors.white,
//                       fontSize: 20,
//                       fontWeight: FontWeight.bold,
//                     ),
//                   ),
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }



// parentinfo.drat

// import 'package:flutter/material.dart';

// class ParentInfoScreen extends StatelessWidget {
//   final TextEditingController nameController = TextEditingController();
//   final TextEditingController emailController = TextEditingController();
//   final TextEditingController phoneController = TextEditingController();
//   final TextEditingController passwordController = TextEditingController();

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.white,
//       body: SafeArea(
//         child: SingleChildScrollView(
//           padding: EdgeInsets.all(20),
//           child: Column(
//             mainAxisAlignment: MainAxisAlignment.start,
//             // crossAxisAlignment: CrossAxisAlignment.center,
//             crossAxisAlignment: CrossAxisAlignment.end,
//             children: [
//               // صورة العائلة
//               Image.asset(
//                 'images/parentinfo.jpeg', // غيري مسار الصورة حسب مكانها عندك
//                 width: 400,
//                 height: 250,
//                 fit: BoxFit.cover,
//               ),

//               SizedBox(height: 10),
//               Text(
//                 'بيانات ولي الأمر',
//                 textAlign: TextAlign.right,
//                 style: TextStyle(fontSize: 30, fontWeight: FontWeight.w100),
//               ),
//               SizedBox(height: 20),

//               // صناديق الإدخال
//               buildTextField(nameController, 'الاسم'),
//               SizedBox(height: 15),
//               buildTextField(emailController, 'البريد الإلكتروني'),
//               SizedBox(height: 15),
//               buildTextField(phoneController, 'رقم الجوال'),
//               SizedBox(height: 15),
//               buildTextField(
//                 passwordController,
//                 'كلمة المرور',
//                 obscureText: true,
//               ),
//               SizedBox(height: 30),

//               Container(
//                 width: 300,
//                 padding: EdgeInsets.symmetric(vertical: 16),
//                 decoration: BoxDecoration(
//                   borderRadius: BorderRadius.circular(15),
//                   gradient: LinearGradient(
//                     colors: [
//                       Color.fromARGB(255, 200, 172, 249), // موف فاتح
//                       Color(0xFF7C4DFF), // موف أغمق
//                     ],
//                     begin: Alignment.topLeft,
//                     end: Alignment.bottomRight,
//                   ),
//                 ),
//                 child: Center(
//                   child: Text(
//                     "تسجيل ",
//                     style: TextStyle(
//                       color: Colors.white,
//                       fontSize: 20,
//                       fontWeight: FontWeight.bold,
//                     ),
//                   ),
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }

//   // دالة لتسهيل إنشاء صناديق الإدخال
//   Widget buildTextField(
//     TextEditingController controller,
//     String hintText, {
//     bool obscureText = false,
//   }) {
//     return TextField(
//       controller: controller,
//       textAlign: TextAlign.right,
//       obscureText: obscureText,
//       decoration: InputDecoration(
//         filled: true,
//         fillColor: const Color.fromARGB(
//           255,
//           207,
//           233,
//           245,
//         ), // اللون الأزرق السماوي
//         hintText: hintText,
//         hintStyle: TextStyle(color: Colors.black),
//         border: OutlineInputBorder(
//           borderRadius: BorderRadius.circular(12),
//           borderSide: BorderSide.none,
//         ),
//         contentPadding: EdgeInsets.symmetric(vertical: 16, horizontal: 20),
//       ),
//       style: TextStyle(color: Colors.black),
//     );
//   }
// }




// keys.dart

// import 'package:flutter/material.dart';
// import 'singin.dart'; // الشاشة التي سننتقل إليها

// class KeysScreen extends StatelessWidget {
//   final TextEditingController c1 = TextEditingController();
//   final TextEditingController c2 = TextEditingController();
//   final TextEditingController c3 = TextEditingController();
//   final TextEditingController c4 = TextEditingController();
//   final TextEditingController nameController = TextEditingController();

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Column(
//         children: [
//           // الصورة الأولى أعلى الشاشة
//           Image.asset(
//             "images/keys1.jpeg",
//             width: double.infinity,
//             height: 300,
//             fit: BoxFit.cover,
//           ),

//           // باقي الصفحة: صورة خلفية + عناصر فوقها
//           Expanded(
//             child: Container(
//               width: double.infinity,
//               decoration: BoxDecoration(
//                 image: DecorationImage(
//                   image: AssetImage("images/background.jpeg"),
//                   fit: BoxFit.cover,
//                 ),
//               ),
//               child: Column (
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 children: [
//                   // 4 صناديق الإدخال
//                   Row(
//                     mainAxisAlignment: MainAxisAlignment.center,
//                     children: [
//                       _buildBox(c1),
//                       SizedBox(width: 10),
//                       _buildBox(c2),
//                       SizedBox(width: 10),
//                       _buildBox(c3),
//                       SizedBox(width: 10),
//                       _buildBox(c4),
//                     ],
//                   ),

//                   SizedBox(height: 40),

//                   // زر "تمت المهمة"
//                   GestureDetector(
//                     onTap: () {
//                       String childName = nameController.text;
//                       // هنا نجمع الرقم السري من الصناديق الأربعة
//                       String pin = c1.text + c2.text + c3.text + c4.text;

//                       Navigator.push(
//                         context,
//                         MaterialPageRoute(
//                           builder: (context) =>
//                               SignInScreen(
//                                 childName: childName ,
//                                 pin: pin, ),
//                         ),
//                       );
//                     },
//                     child: Container(
//                       width: 300,
//                       padding: EdgeInsets.symmetric(vertical: 16),
//                       decoration: BoxDecoration(
//                         borderRadius: BorderRadius.circular(15),
//                         gradient: LinearGradient(
//                           colors: [
//                             Color(0xFFB388FF), // موف فاتح
//                             Color(0xFF7C4DFF), // موف أغمق
//                           ],
//                           begin: Alignment.topLeft,
//                           end: Alignment.bottomRight,
//                         ),
//                       ),
//                       child: Center(
//                         child: Text(
//                           "تمت المهمة",
//                           style: TextStyle(
//                             color: Colors.white,
//                             fontSize: 20,
//                             fontWeight: FontWeight.bold,
//                           ),
//                         ),
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   // صندوق إدخال رقم واحد
//   Widget _buildBox(TextEditingController controller) {
//     return Container(
//       width: 60,
//       height: 60,
//       alignment: Alignment.center,
//       decoration: BoxDecoration(
//         gradient: LinearGradient(
//           colors: [Color(0xFF9C27B0), Color(0xFFE1BEE7)],
//         ),
//         borderRadius: BorderRadius.circular(15),
//       ),
//       child: TextField(
//         controller: controller,
//         textAlign: TextAlign.center,
//         keyboardType: TextInputType.number,
//         maxLength: 1,
//         style: TextStyle(fontSize: 28, color: Colors.white),
//         decoration: InputDecoration(counterText: "", border: InputBorder.none),
//       ),
//     );
//   }
// }







//signin.dart


// import 'package:flutter/material.dart';
// import 'keys.dart';

// class SignInScreen extends StatefulWidget {
//   final String childName;
//   final String pin; // ← لازم يكون نفس الاسم هنا

//   const SignInScreen({Key? key, required this.childName, required this.pin})
//     : super(key: key);

//   @override
//   _SignInScreenState createState() => _SignInScreenState();
// }

// class _SignInScreenState extends State<SignInScreen> {
//   final List<TextEditingController> _controllers = List.generate(
//     4,
//     (_) => TextEditingController(),
//   );

//   @override
//   void dispose() {
//     _controllers.forEach((c) => c.dispose());
//     super.dispose();
//   }

//   void checkPin() {
//     String enteredPin = _controllers.map((c) => c.text).join();
//     if (enteredPin == widget.pin) {
//       print("الرقم صحيح!");
//       // هنا ممكن تنقل للصفحة الرئيسية
//     } else {
//       print("الرقم خاطئ!");
//       // هنا ممكن تعرض رسالة خطأ للمستخدم
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.white, // لون الخلفية
//       body: SingleChildScrollView(
//         child: Padding(
//           padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 40),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.center,
//             children: [
//               // الصورة
//               Image.asset('images/signin.jpeg', width: 200, height: 250),
//               SizedBox(height: 20),

//               // النص الترحيبي مع اسم الطفل
//               Text(
//                 "مرحبا بك يا ${widget.childName}",
//                 style: TextStyle(
//                   color: Colors.black,
//                   fontSize: 30,
//                   fontWeight: FontWeight.bold,
//                 ),
//               ),
//               SizedBox(height: 90),

//               // نص ادخل مفتاحك السري
//               Text(
//                 "ادخل مفتاحك السري",
//                 style: TextStyle(color: Colors.black, fontSize: 18),
//               ),
//               SizedBox(height: 16),

//               // الصفوف لأربع صناديق الرقم السري

//               // 4 صناديق الإدخال
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 children: List.generate(
//                   4,
//                   (index) => Padding(
//                     padding: EdgeInsets.symmetric(horizontal: 5),
//                     child: _buildBox(_controllers[index]),
//                   ),
//                 ),
//               ),

//               SizedBox(height: 30),

//               // زر الدخول
//               ElevatedButton(
//                 style: ElevatedButton.styleFrom(
//                   padding: EdgeInsets.zero, // مهم جداً
//                   backgroundColor: Colors.transparent, // شيل خلفية الزر
//                   shadowColor: Colors.transparent, // شيل الظل
//                 ),
//                 onPressed: () {
//                   Navigator.push(
//                     context,
//                     MaterialPageRoute(builder: (context) => KeysScreen()),
//                   );
//                   // هنا تضيفي ما بيصير عند الضغط على الزر
//                 },
//                 child: Container(
//                   //
//                   width: double.infinity,
//                   height: 60,

//                   padding: EdgeInsets.symmetric(vertical: 16),
//                   decoration: BoxDecoration(
//                     borderRadius: BorderRadius.circular(15),
//                     gradient: LinearGradient(
//                       colors: [
//                         Color(0xFFB388FF), // موف فاتح
//                         Color(0xFF7C4DFF), // موف أغمق
//                       ],
//                       begin: Alignment.topLeft,
//                       end: Alignment.bottomRight,
//                     ),
//                   ),
//                   child: Center(
//                     child: Text(
//                       "دخول",
//                       style: TextStyle(
//                         color: Colors.white,
//                         fontSize: 20,
//                         fontWeight: FontWeight.bold,
//                       ),
//                     ),
//                   ),
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }

//   Widget _buildBox(TextEditingController controller) {
//     return Container(
//       width: 60,
//       height: 60,
//       alignment: Alignment.center,
//       decoration: BoxDecoration(
//         gradient: LinearGradient(
//           colors: [Color(0xFF9C27B0), Color(0xFFE1BEE7)],
//         ),
//         borderRadius: BorderRadius.circular(15),
//       ),
//       child: TextField(
//         controller: controller,
//         textAlign: TextAlign.center,
//         keyboardType: TextInputType.number,
//         maxLength: 1,
//         style: TextStyle(fontSize: 28, color: Colors.white),
//         decoration: InputDecoration(counterText: "", border: InputBorder.none),
//       ),
//     );
//   }
// }











