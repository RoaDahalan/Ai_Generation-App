import 'package:flutter/material.dart';
import 'package:generate_ai/Common/Commons.dart';
import 'package:generate_ai/Controller/ForgetPass_Controllers/NewPass_Controller.dart';
import 'package:generate_ai/Services/Auth_Supa.dart';
import 'package:generate_ai/View/ForgetPass_Pages/NewPass_Screen.dart';
import 'package:get/get.dart';
import 'package:pinput/pinput.dart';
class ForgetpassTwo extends StatelessWidget {
  const ForgetpassTwo({super.key});

  @override
  Widget build(BuildContext context) {
    final NewpassController controller = Get.find<NewpassController>();
    final AuthService _authService = AuthService();

    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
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
                  "نسيت كلمة المرور؟",
                  style: TextStyle(
                    fontFamily: 'AlJazeera',
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
              ),
              const SizedBox(height: 60),
              const Padding(
                padding: EdgeInsets.only(left: 160),
                child: Text(
                  "قم بإدخال الرمز الخاص الذي قمنا بارساله ",
                  textDirection: TextDirection.rtl,
                  style: TextStyle(
                    fontFamily: 'AlJazeera',
                    fontSize: 13,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
              ),

              const SizedBox(height: 45),

              Pinput(
                length: 6,
                separatorBuilder: (index) => const SizedBox(width: 12), // spaces
                // 1. التنسيق الافتراضي (اللون العادي)
                defaultPinTheme: PinTheme(
                  width: 50,
                  height: 50,
                  decoration: BoxDecoration(
                    border: Border.all(
                        color: Colors.grey,
                      width: 1.5
                    ),
                    borderRadius: BorderRadius.circular(5),
                  ),
                ),

                ///////////////////////////////////
                // 2. تنسيق الخطأ (عندما يكون الكود خطأ يتحول للأحمر مثلاً)
                errorPinTheme: PinTheme(
                  width: 50,
                  height: 50,
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.red), // إطار أحمر
                    borderRadius: BorderRadius.circular(5),
                    color: Colors.red.shade50, // خلفية حمراء خفيفة
                  ),
                ),
                onCompleted: (pin) => controller.verifyOtpCode(pin),

              ),

              const SizedBox(height: 60,),
              customGradientButton(
                  title: 'ارسال',
                  onPressed: () {

                    Get.to(()=>NewpassScreen());
                  }
              ),


            ],
          ),
        ],
      ),
    );
  }
}