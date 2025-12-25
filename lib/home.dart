import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key, required String childName});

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
            // لون الخلفية البنفسجي الفاتح
            child: SafeArea(
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    // رح نحط المحتوى هون خطوة خطوة
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 30,
                      ),
                      child: Row(
                        children: [
                          SvgPicture.asset(
                            'images/menu.svg',
                            width: 28,
                            height: 28,
                          ),
                          SizedBox(width: 10),

                          const Text(
                            "مرحبا بك",
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Spacer(),
                          SvgPicture.asset(
                            'images/not.svg',
                            width: 26,
                            height: 26,
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 8),
                    Row(
                      children: [
                        SvgPicture.asset('images/hart.svg'),
                        SizedBox(width: 10),
                        SvgPicture.asset('images/energy.svg'),
                        SizedBox(width: 10),
                        SvgPicture.asset('images/mytree.svg'
                        ,
  width: 28,
  height: 28,),
                      ],
                    ),
                    SizedBox(height: 50),
                  ],
                ),
              ),
            ),
          ),
          Positioned(
            top: 200, // مكانه على الخلفية
            left: 0,
            right: 0,
            bottom: 0, // ضروري لتحديد العرض
            child: Container(
              width: double.infinity,
              color: Colors.white,

              // decoration: BoxDecoration(
              //   image: DecorationImage(image: AssetImage("images/whitebakegroung.jpeg")),
              //   borderRadius: BorderRadius.only(topLeft: Radius.circular(20),topRight: Radius.circular(20))
              // ),
            ),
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
          
                   image: AssetImage('images/move.jpeg'), 
                  ),
                  borderRadius: BorderRadius.circular(20), 
               ),
               
                child: Center(
                  child: Align(
                 alignment: Alignment.bottomCenter, // الزر سيكون في أسفل الصورة
                  child: Padding(
                   padding: const EdgeInsets.only(bottom: 10),
              child: ElevatedButton(
                onPressed: () {
                  // ضع هنا الكود الذي تريد تنفيذه عند الضغط على الزر
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color.fromARGB(255, 247, 198, 124), // لون الزر برتقالي
                  padding: const EdgeInsets.symmetric(
                      horizontal: 20, vertical: 10),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15)),
                ),
                child: const Text(
                  'انتقل',
                  style: TextStyle(
                    color: Colors.white, // لون النص أبيض
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
                  )
                  )
            ),
                  ),
            //      
                  SizedBox(width: 10),
                  Image.asset('images/drow.jpeg'),
                  SizedBox(width: 5),
                  SizedBox(
                    width: double.infinity,
                    height: 55,
                    child: ElevatedButton(
                       onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color.fromARGB(
                          255,
                          249,
                          194,
                          212,
                        ), // لون الزر زهري
                        padding: const EdgeInsets.symmetric(
                          horizontal: 40,
                          vertical: 15,
                        ),
                          shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20),
                        ),
                      ),
                      child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        SvgPicture.asset('images/planets.svg'
                        ,
  width: 28,
  height: 28,),
                        SvgPicture.asset('images/gift.svg',
  width: 28,
  height: 28,),
                        SvgPicture.asset('images/heart.svg',
  width: 28,
  height: 28,),
                        SvgPicture.asset('images/picture.svg',
  width: 28,
  height: 28,),
                      ],
                    ),
                      
                    ),
                    
                  ),
                
                  SizedBox(width: 50),
                  Image.asset('images/voice.png'),
                   SizedBox(width: 50),
                   Image.asset('images/story.png'),
                   SizedBox(width: 50),
                   Image.asset('images/hope.png'),
                  //************************** */
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
