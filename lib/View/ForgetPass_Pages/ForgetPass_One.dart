import 'package:flutter/material.dart';
import 'package:generate_ai/Common/Commons.dart';
import 'package:generate_ai/Controller/ForgetPass_Controllers/NewPass_Controller.dart';
import 'package:generate_ai/Services/Auth_Supa.dart';
import 'package:generate_ai/View/ForgetPass_Pages/ForgetPass_Two.dart';
import 'package:get/get.dart';
class ForgetpassOne extends StatelessWidget {
  const ForgetpassOne({super.key});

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
                padding: EdgeInsets.only(left: 20),
                child: Text(
                  "أدخل بريدك الإلكتروني وسنرسل لك الرمز الخاص لإعادة تعيين كلمة المرور.",
                  textDirection: TextDirection.rtl,
                  style: TextStyle(
                    fontFamily: 'AlJazeera',
                    fontSize: 13,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
              ),

              const SizedBox(height: 30),
              const Padding(
                padding: EdgeInsets.only(left: 290),
                child: Text(
                  "البريد الإلكتروني",
                  style: TextStyle(
                    fontFamily: 'AlJazeera',
                    fontSize: 13,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
              ),
              const SizedBox(height: 10),
              Padding(
                padding: const EdgeInsets.only(left: 5),
                child: customTextField(
                  hintText: 'البريد الإلكتروني',
                  suffixIcon: const Icon(Icons.email_outlined),

                  controller: controller.emailController,

                  obscureText: false,
                ),
              ),


              /////
              const SizedBox(height: 60,),
              customGradientButton(
                  title: 'ارسال',
                  // داخل زر الإرسال في ForgetpassOne
                onPressed: () => controller.sendOtpCode(),

                  // onPressed: () async {
                  //   if (controller.emailController.text.isNotEmpty) {
                  //     await _authService.sendOTP(controller.emailController.text);
                  //     Get.to(() => ForgetpassTwo(email: controller.emailController.text));
                  //   } else {
                  //     Get.snackbar("تنبيه", "يرجى إدخال البريد الإلكتروني أولاً");
                  //   }
                  // }
              ),


            ],
          ),
        ],
      ),
    );
  }
}
