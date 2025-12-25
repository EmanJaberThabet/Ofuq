import 'package:flutter/material.dart';
import 'package:flutter_application_1/choicedrow.dart';
import 'package:flutter_application_1/home.dart';
import 'package:flutter_application_1/logo.dart';

void main() {
  runApp(MyAPP());
}

class MyAPP extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      // home: HomeScreen(childName: 'OMAR',),
      home: ChoiceDrowScreen(),
      
    );
  }
}
