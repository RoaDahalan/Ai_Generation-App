import 'package:flutter/cupertino.dart';
import 'package:generate_ai/Common/Commons.dart';
import 'package:generate_ai/Controller/LoginController.dart';
import 'package:flutter/material.dart';
import 'package:generate_ai/View/ForgetPass_Pages/ForgetPass_One.dart';
import 'package:generate_ai/View/In_App/Navigation_Page.dart';
import 'package:generate_ai/View/Register_Pages/Register_Boarding.dart';
import 'package:get/get.dart';

// يجب اكمال شروط زر تسجيل الدخول للتحقق من وجود المستخدم في الداتا بيز و التحقق من صحة كلمة المرور

class Loginscreen extends StatelessWidget {
   Loginscreen({super.key});

  //  final Logincontroller controller = Get.put(Logincontroller());
  @override
  Widget build(BuildContext context) {

    final Logincontroller controller = Get.find<Logincontroller>();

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
                "تسجيل الدخول",
                style: TextStyle(
                    fontFamily: 'AlJazeera',
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                ),
              ),
            ),
            const SizedBox(height: 20),
            const Padding(
              padding: EdgeInsets.only(left: 130),
              child: Text(
                ".أهلاً بك مجدداً. عالم من الإبداع الاصطناعي ينتظرك",
                style: TextStyle(
                  fontFamily: 'AlJazeera',
                  fontSize: 13,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
            ),

            const SizedBox(height: 20),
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
                suffixIcon: const Icon(CupertinoIcons.mail),
                controller: controller.emailController,
                obscureText: false,
              ),
            ),

            const SizedBox(height: 30),
            const Padding(
              padding: EdgeInsets.only(left: 315),
              child: Text(
                "كلمة المرور",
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
                hintText: 'كلمة المرور',
                suffixIcon: const Icon(CupertinoIcons.lock),
                controller: controller.passController,
                obscureText: false,
              ),
            ),

            const SizedBox(height: 15,),
            Padding(
              padding: const EdgeInsets.only(right: 250),
              child: InkWell(
                onTap: (){
                  Get.to(()=>ForgetpassOne());
                },
                child: const Text(
                  "هل نسيت كلمة المرور؟",
                  style: TextStyle(
                    fontFamily: 'AlJazeera',
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF4F46E5),
                  ),
                ),
              ),
            ),

            /////
            const SizedBox(height: 30,),
            customGradientButton(
                title: 'تسجيل الدخول',
                onPressed: () {
                  controller.login();
                }
            ),

            const SizedBox(height: 30,),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                InkWell(
                  onTap: (){
                    Get.to(()=>RegisterBoarding());
                  },
                  child: const Text(
                    "إنشاء حساب",
                    style: TextStyle(
                      fontFamily: 'AlJazeera',
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF4F46E5),
                    ),
                  ),
                ),

                const Text(
                  "  ليس لديك حساب؟",
                  style: TextStyle(
                    fontFamily: 'AlJazeera',
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 30,),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  height: 2,
                  color: Colors.grey.withOpacity(0.3),
                  width: 150,
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  child: const Text(
                    "أو",
                    textDirection: TextDirection.rtl,
                    style: TextStyle(
                      fontFamily: 'AlJazeera',
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      color: Colors.grey,
                    ),
                  ),
                ),
                Container(
                  height: 2,
                  color: Colors.grey.withOpacity(0.3),
                  width: 150,
                ),
              ],
            ),
            const SizedBox(height: 30,),


            Container(
              height: 45,
              width: 320,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(5),
                color: CupertinoColors.systemGrey6,
              ),
              child: InkWell(
                onTap: (){
                  controller.loginWithGoogle();
                },
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text(
                      "تسجيل الدخول بواسطة Google",
                      textDirection: TextDirection.rtl,
                      style: TextStyle(
                        fontFamily: 'AlJazeera',
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                    ),
                    SizedBox(width: 5,),
                    Image.asset("images/google.png" , height: 24 , width: 24,)
                  ],
                ),
              ),
            ),

            const SizedBox(height: 90,),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                InkWell(
                  onTap: (){

                  },
                  child: const Text(
                    "English",
                    style: TextStyle(
                      fontFamily: 'AlJazeera',
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF9590EF),
                    ),
                  ),
                ),

                SizedBox(width: 25,),

                InkWell(
                  onTap: (){

                  },
                  child: const Text(
                    "الخصوصية",
                    style: TextStyle(
                      fontFamily: 'AlJazeera',
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF9590EF),
                    ),
                  ),
                ),

                SizedBox(width: 25,),

                InkWell(
                  onTap: (){

                  },
                  child: const Text(
                    "المساعدة",
                    style: TextStyle(
                      fontFamily: 'AlJazeera',
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF9590EF),
                    ),
                  ),
                ),
              ],
            )
          ],
        ),
      ],
      ),
    );
  }
}