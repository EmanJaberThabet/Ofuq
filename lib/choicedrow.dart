import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class ChoiceDrowScreen extends StatelessWidget {
  const ChoiceDrowScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Container(
            height: double.infinity,
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage('images/homeback.jpeg'),
                fit: BoxFit.cover,
              ),
            ),
            child: SafeArea(
              child: SingleChildScrollView(
                child: Column(
                  children: [
                  // رح نحط المحتوى هون خطوة خطوة
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 75,
                        vertical: 30,
                      ),
                      child: Row(
                        children: [
                          SvgPicture.asset(
                            'images/back.svg',
                            width: 28,
                            height: 28,
                          ),
                          SizedBox(width: 10),
                          const Center(
                           child: Text(
                            " اختر مغامرتك",
                            style: TextStyle(
                              
                              color: Color.fromARGB(255, 11, 107, 185),
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                           ),
                          Spacer(),
                          SvgPicture.asset(
                            'images/search.svg',
                            width: 26,
                            height: 26,
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 8),
                  ]
             ),
              )
            )
          ),
          Positioned(
            top: 150, // مكانه على الخلفية
            left: 0,
            right: 0,
            bottom: 0, // ضروري لتحديد العرض
            child: Container(
              width: double.infinity,
              color: Colors.white,
              
               )
             ),
             Positioned(
            top: 150, // مكانه على الخلفية
            left: 0,
            right: 0,
            bottom: 0,
            child: SingleChildScrollView(
              // ضروري لتحديد العرض
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                  width: 300,
                  height: 300,
                  decoration: BoxDecoration(
                 image: DecorationImage(
          
                   image: AssetImage('images/space.jpeg'), 
                  ),
                  borderRadius: BorderRadius.circular(20), 
               ),
                )
                ]
                 )
            )
             )
        ]
      )
    );
  }
}

