import 'package:flutter/material.dart';
import 'package:generate_ai/Common/Commons.dart';
import 'package:generate_ai/View/Register_Pages/Register_Screen.dart';
import 'package:get/get.dart';
class RegisterBoarding extends StatelessWidget {
  const RegisterBoarding({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Directionality(
        textDirection: TextDirection.rtl,
        child: Stack(
          children:[

            pageTheme(),

            Column(
              // mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const SizedBox(height: 175),
                const Center(
                  child: Text(
                    "GeneratePromptAI",
                    style: TextStyle(
                        fontFamily: 'AlJazeera',
                        fontSize: 30,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF4F46E5),
                        shadows: [
                          BoxShadow(
                            color: const Color(0xFF9590EF),
                            blurRadius: 150,
                            spreadRadius: 2,
                          )
                        ]
                    ),
                  ),
                ),

                const SizedBox(height: 35),
                const Center(
                  child: Text(
                    "إنشاء حساب جديد",
                    style: TextStyle(
                      fontFamily: 'AlJazeera',
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                ),

                SizedBox(height: 10,),
                 Stack(
                    // alignment: AlignmentGeometry.center,
                    alignment: Alignment.center,
                    children: [
                      Container(
                        width: 250,
                        height: 250,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                          gradient: RadialGradient(
                            // radius: 0.7,
                            colors: [
                              const Color(0xFF9590EF).withOpacity(0.25),
                              Colors.transparent,
                            ],
                            stops:  const [0.0, 1.0],
                          ),
                          boxShadow: [
                            BoxShadow(
                              color:  const Color(0xFF9590EF).withOpacity(0.25),
                              blurRadius: 500,
                              spreadRadius: 10,
                              offset: const Offset(0, 0),
                            ),],),),
                      Image.asset(
                        'images/rocket.png',
                        height: 110,
                        width: 110,
                      ),
                    ],
                  ),

                const SizedBox(height: 35),
                const Center(
                  child: Text(
                    "انضم إلى مستقبل الإبداع المدعوم بالذكاء الاصطناعي",
                    style: TextStyle(
                      fontFamily: 'AlJazeera',
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                ),

                SizedBox(height: 20,),
                const Center(
                  child: Text(
                    "ابدأ تجربتك المجانية لمدة 7 أيام الآن!",
                    style: TextStyle(
                      fontFamily: 'AlJazeera',
                      fontSize: 13,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF4F46E5),
                    ),
                  ),
                ),

                const SizedBox(height: 15),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 50),
                  child: Center(
                    child: Text(
                      "وصول كامل لجميع ميزات Alchemy AI المتقدمة",
                      textAlign: TextAlign.center,
                      textDirection: TextDirection.rtl,
                      style: TextStyle(
                        fontFamily: 'AlJazeera',
                        fontSize: 11,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                    ),
                  ),
                ),

                ///////////////////////////////////////////////////////
                /////
                const SizedBox(height: 50,),
                customGradientButton(
                    title: 'ابدأ الان',
                    onPressed: () {
                      Get.to(()=> RegisterScreen());
                    }
                ),

              ],
            ),
          ],
        ),
      ),
    );
  }
}
