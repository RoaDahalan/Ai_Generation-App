import 'package:flutter/material.dart';
import 'package:generate_ai/Common/Commons.dart';
import 'package:generate_ai/Controller/ForgetPass_Controllers/NewPass_Controller.dart';
import 'package:generate_ai/View/LoginScreen.dart';
import 'package:get/get.dart';
class NewpassBoarding extends StatelessWidget {
  const NewpassBoarding({super.key});

  @override
  Widget build(BuildContext context) {
    // final NewpassController controller = Get.find<NewpassController>();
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

                SizedBox(height: 70,),
                Center(
                  child: Image.asset(
                      'images/Iconly.png',
                    height: 115,
                    width: 115,
                  ),
                ),

                const SizedBox(height: 35),
                const Center(
                  child: Text(
                    "تم تغيير كلمة المرور بنجاح",
                    style: TextStyle(
                      fontFamily: 'AlJazeera',
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                ),
                const SizedBox(height: 30),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 50),
                  child: Center(
                    child: Text(
                      "تم تحديث كلمة المرور الخاصة بك. يمكنك الآن تسجيل الدخول باستخدام بيانات الاعتماد الجديدة.",
                      textAlign: TextAlign.center,
                      textDirection: TextDirection.rtl,
                      style: TextStyle(
                        fontFamily: 'AlJazeera',
                        fontSize: 12,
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
                    title: 'العودة الى الرئيسية',
                    onPressed: () {
                      // Get.to(()=> Loginscreen());
                    }
                ),

                SizedBox(height: 40 ,),
                  Center(
                  child: InkWell(
                    onTap: (){
                      Get.to(()=> Loginscreen());
                    },
                    child: Text(
                      "تسجيل الدخول الآن",
                      style: TextStyle(
                        fontFamily: 'AlJazeera',
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF4F46E5),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
