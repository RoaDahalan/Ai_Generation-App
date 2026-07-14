import 'package:generate_ai/View/LoginScreen.dart';
import 'package:generate_ai/main.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class Onboardingcontroller extends GetxController {
  var currentPage = 0.obs;
  late PageController pageController;

  static const String prefBoardingComplete = "boarding_complete";


  // تعريف الصفحات كقائمة منفصلة
  late List<Widget> pages;

  // var isComplete = prefs?.getBool(Onboardingcontroller.prefBoardingComplete);

  @override
  void onInit() {
    super.onInit();

    // if(isComplete == true){
    //   Get.to(()=>Loginscreen());
    // }

    pageController = PageController();

    // تهيئة الصفحات عند تشغيل الكنترولر
    pages = [
      widjet1(),
      widjet2(),
      widjet3(),
      widjet4(),
    ];
  }

  @override
  void onClose() {
    pageController.dispose();
    super.onClose();
  }


  void nextPage() async {
    if (currentPage.value == pages.length - 1) {
      await prefs?.setBool(Onboardingcontroller.prefBoardingComplete, true);
      Get.off(() => Loginscreen());
    } else {
      pageController.nextPage(
          duration: const Duration(milliseconds: 400),
          curve: Curves.easeInOut);
    }
  }

  Widget widjet1() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Stack(
          alignment: Alignment.center,
          children: [
            // التدرج الدائري الخلفي
            Container(
              width: 300,
              height: 300,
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
                    blurRadius: 250,
                    spreadRadius: 10,
                    offset: const Offset(0, 0),
                  ),
                ],
              ),
            ),
            // الدائرة الوسطى
            Image.asset(
              'images/Ellipse 1.png', // تأكد من المسار الصحيح في pubspec
              height: 153,
              width: 153,
            ),
            // الشعار
            Image.asset(
              'images/logo 2.png',
              height: 85,
              width: 85,
            ),

          ],
        ),
        const SizedBox(height: 10),
        const Text(
          "GeneratePromptAI",
          style: TextStyle(
            fontFamily: 'AlJazeera',
            fontSize: 30,
            fontWeight: FontWeight.bold,
            color: Color(0xFF4F46E5),
            shadows: [
              BoxShadow(
                color: Color(0xFF9590EF),
                blurRadius: 100,
                spreadRadius: 2,
              )
            ]
          ),
        ),
        const SizedBox(height: 15),
        const Text(
          "حول أفكارك إلى أوامر احترافية",
          textAlign: TextAlign.center,
          style: TextStyle(
            fontFamily: 'AlJazeera',
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ),
        const SizedBox(height: 15),
        const Text(
          "أطلق العنان لقوة الإبداع الاصطناعي",
          textAlign: TextAlign.center,
          style: TextStyle(
            fontFamily: 'AlJazeera',
            fontSize: 11,
            color: Colors.black,
          ),
        ),

        Expanded(
          child: Container(
            height: 300,
            width: double.infinity,
            decoration: const BoxDecoration(
              color: Colors.white,
            ),
            child: Stack(
              alignment: Alignment.center,
              children: [
                Positioned(
                  right: 220,
                  child: Transform.scale(
                    scale: 0.8,
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(25),
                      child: Image.asset('images/left.png',
                          width: 197, height: 185, fit: BoxFit.cover),
                    ),
                  ),
                ),
          
                Positioned(
                  left: 220,
                  child: Transform.scale(
                    scale: 0.8,
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(25),
                      child: Image.asset('images/right.png',
                          width: 197, height: 185, fit: BoxFit.cover),
                    ),
                  ),
                ),
          
                Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(25),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.2),
                        blurRadius: 15,
                        offset: const Offset(0, 8),
                      ),
                    ],
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(20),
                    child: Image.asset(
                      'images/middle.png',
                      width: 215, height: 200,
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
              ],
            ),
          ),
        )
      ],
    );
  }

  ///////////////////////////////////
  Widget widjet2() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Stack(
          alignment: Alignment.center,
          children: [
            // التدرج الدائري الخلفي
            Container(
              width: 300,
              height: 300,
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
                    blurRadius: 250,
                    spreadRadius: 10,
                    offset: const Offset(0, 0),
                  ),
                ],

              ),
            ),
            // الشعار
            Image.asset(
              'images/logoo.png',
              height: 80,
              width: 80,
            ),
          ],
        ),
        const SizedBox(height: 10),
        const Text(
          "Ad-Free Creation",
          style: TextStyle(
              fontFamily: 'AlJazeera',
              fontSize: 30,
              fontWeight: FontWeight.bold,
              color: Color(0xFF4F46E5),
              shadows: [
                BoxShadow(
                  color: Color(0xFF9590EF),
                  blurRadius: 100,
                  spreadRadius: 2,
                )
              ]
          ),
        ),
        const SizedBox(height: 15),
        const Text(
          "منصة خالية من الإعلانات تماماً لتركيز إبداعي كامل",
          textAlign: TextAlign.center,
          style: TextStyle(
            fontFamily: 'AlJazeera',
            fontSize: 11,
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ),

      ],
    );
  }

  //////////////////////////////
  Widget widjet3() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Stack(
          alignment: Alignment.center,
          children: [
            // التدرج الدائري الخلفي
            Container(
              width: 300,
              height: 300,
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
                    blurRadius: 250,
                    spreadRadius: 10,
                    offset: const Offset(0, 0),
                  ),
                ],
              ),
            ),
            // الشعار
            Image.asset(
              'images/Infinity.png',
              height: 160,
              width: 160,
            ),
          ],
        ),
        const SizedBox(height: 10),
        const Text(
          "Unlimited Possibilities",
          style: TextStyle(
              fontFamily: 'AlJazeera',
              fontSize: 30,
              fontWeight: FontWeight.bold,
              color: Color(0xFF4F46E5),
              shadows: [
                BoxShadow(
                  color: Color(0xFF9590EF),
                  blurRadius: 100,
                  spreadRadius: 2,
                )
              ]
          ),
        ),
        const SizedBox(height: 15),
        const Text(
          "استخدام غير محدود لجميع أدوات التوليد بدون قيود",
          textAlign: TextAlign.center,
          style: TextStyle(
            fontFamily: 'AlJazeera',
            fontSize: 11,
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ),

      ],
    );
  }

  ////////////////////
  Widget buildFeatureCard({
    required String title,
    required String subtitle,
    required String photo,
  }) {
    return Container(
      height: 110,
      width: 430,
      decoration: BoxDecoration(
        gradient: RadialGradient(
          radius: 3.5,
          colors: [
            const Color(0xFFD9D9D9).withOpacity(.4),
            Colors.transparent,
          ],
          stops:  const [0.0, 1.0 ],
        ),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: Colors.white,
          width: 2
        )
      ),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Row(
          children: [
            const SizedBox(width: 10),
            Container(
              height: 40,
              width: 40,
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                  gradient: RadialGradient(
                    colors: [
                      const Color(0xFFD9D9D9).withOpacity(.4),
                      Colors.transparent,
                    ],
                    stops:  const [0.0, .85],
                  ),
                // color: Color(0xE6D9D9D9).withOpacity(0.97),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.white , width: 2)
              ),
              child: Image.asset(photo),
            ),

            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontFamily: 'AlJazeera',
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF5145E5),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    subtitle,
                    style: const TextStyle(
                      fontFamily: 'AlJazeera',
                      fontSize: 12,
                      color: Colors.black,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
  //////
Widget widjet4(){
    return Center(
      child: Padding(
        padding: const EdgeInsets.only(top: 80),
        child: SizedBox(
          height: double.infinity,
          width: double.infinity,
          child: Padding(
            padding: const EdgeInsets.only(right: 13 , bottom: 5 , left: 10),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
               crossAxisAlignment: CrossAxisAlignment.start,
               children: [
                 const Text(
                   "وغيرها الكثير",
                   style: TextStyle(
                     fontFamily: 'AlJazeera',
                     fontSize: 30,
                     fontWeight: FontWeight.bold,
                     color: Color(0xFF5145E5),
                     shadows: [
                       BoxShadow(
                         color:  Color(0xFF9590EF),
                         blurRadius: 60,
                       )
                     ]
                   ),
                 ),
                 const SizedBox(height: 15,),
                 buildFeatureCard(
                     title: "أدوات احترافية",
                     subtitle: "مزايا متقدمة تشمل الإدخال الصوتي ووضع الخبير وغيرها",
                     photo: 'images/one.png'
                 ),
                 const SizedBox(height: 10,),
                 buildFeatureCard(
                     title: "مكتبة الأوامر السرية",
                     subtitle: "احصل على أوامر حصرية تساعدك في مشاريعك",
                     photo: 'images/two.png'
                 ),
                 const SizedBox(height: 10,),
                 buildFeatureCard(
                     title: "دعم فني سريع",
                     subtitle: "تواصل مباشر مع فريقنا التقني على مدار الساعة",
                     photo: 'images/three.png'
                 ),
                 const SizedBox(height: 10,),
                 buildFeatureCard(
                     title: "مدخلات أوسع",
                     subtitle: "سعة إدخال تصل إلى 2000 حرف",
                     photo: 'images/four.png'
                 ),
               ],
            ),
          ),
        ),
      ),
    );
}
}