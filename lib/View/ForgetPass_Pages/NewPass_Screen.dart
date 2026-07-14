import 'package:flutter/material.dart';
import 'package:generate_ai/Common/Commons.dart';
import 'package:generate_ai/Controller/ForgetPass_Controllers/NewPass_Controller.dart';
import 'package:generate_ai/View/ForgetPass_Pages/NewPass_Boarding.dart';
import 'package:get/get.dart';
class NewpassScreen extends StatelessWidget {
   NewpassScreen({super.key});

  @override
  Widget build(BuildContext context) {

    final NewpassController controller = Get.find<NewpassController>();

    return Scaffold(
      backgroundColor: Colors.white,
      body: Directionality(
        textDirection: TextDirection.rtl,
        child: Stack(
          children:[

            pageTheme(),

            Column(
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
                    "إنشاء كلمة مرور جديدة",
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
                  padding: EdgeInsets.only(left: 50),
                  child: Text(
                    "يجب أن تكون كلمة المرور الجديدة مختلفة عن تلك المستخدمة سابقاً.",
                    textDirection: TextDirection.rtl,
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
                    "كلمة المرور الجديدة",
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
                    hintText: 'كلمة المرور ',
                    prefixIcon: const Icon(Icons.lock_outline_rounded),
                    controller: controller.passController,
                    onChanged: (val) => controller.password.value = val,
                    obscureText: false,
                  ),
                ),

                const SizedBox(height: 30),
                const Padding(
                  padding: EdgeInsets.only(left: 305),
                  child: Text(
                    "تأكيد كلمة المرور",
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
                    prefixIcon: const Icon(Icons.lock_outline_rounded),
                    controller: controller.confirmPassController,
                    obscureText: false,
                  ),
                ),

                // IMPORTANTTTTTT
                const SizedBox(height: 20,),

                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Obx(
                      () => Column(
                      children: [
                        buildValidationItem("8 أحرف على الأقل", controller.isLongEnough , 15),
                        buildValidationItem("يحتوي على أرقام", controller.hasNumber , 15),
                        buildValidationItem("رموز خاصة (مثال: !@#)", controller.hasSpecialChar, 15),
                      ],
                    )
                    ),
                  ),

                ///////////////////////////////////////////////////////
                /////
                const SizedBox(height: 30,),
                customGradientButton(
                    title: 'حفظ كلمة المرور',
                  onPressed: () => controller.changePassword(),
                ),

              ],
            ),
          ],
        ),
      ),
    );
  }
}