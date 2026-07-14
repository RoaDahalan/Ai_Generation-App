import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:generate_ai/Common/Commons.dart';
import 'package:generate_ai/Controller/RegisterController.dart';
import 'package:generate_ai/View/LoginScreen.dart';
import 'package:get/get.dart';
class RegisterScreen extends StatelessWidget {
   RegisterScreen({super.key});

  @override
  Widget build(BuildContext context) {

    final Registercontroller controller = Get.find<Registercontroller>();

    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children:[

          pageTheme(),

          Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(height: 110),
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

              const SizedBox(height: 20),
              const Padding(
                padding: EdgeInsets.only(left: 290),
                child: Text(
                  "اسم المستخدم",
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
                  hintText: 'الاسم',
                  suffixIcon: const Icon(CupertinoIcons.person),
                  controller: controller.nameController,
                  obscureText: false,
                ),
              ),

              const SizedBox(height: 25),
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

              const SizedBox(height: 25),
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
                  onChanged: (val) {
                    // هذا السطر هو "المحرك" الذي سيلون الأيقونات
                    controller.password.value = val;
                  },
                ),
              ),

              const SizedBox(height: 5),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Directionality(
                  textDirection: TextDirection.rtl,
                  child: Obx(
                          () => Row(
                            mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          buildValidationItem("8 أحرف على الأقل", controller.isLongEnough , 11),
                          buildValidationItem("يحتوي على أرقام", controller.hasNumber , 11),
                          buildValidationItem("رموز خاصة (مثال: !@#)", controller.hasSpecialChar , 11),
                        ],
                      )
                  ),
                ),
              ),

              const SizedBox(height: 10),
              const Padding(
                padding: EdgeInsets.only(left: 300),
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
                  suffixIcon: const Icon(CupertinoIcons.lock),
                  controller: controller.confirmPassController,
                  obscureText: false,
                ),
              ),

              const SizedBox(height: 15,),
              Expanded(
                child: Directionality(
                  textDirection: TextDirection.rtl,
                  child: Row(
                    children: [
                      Obx(() => Checkbox(
                        value: controller.isChecked.value,
                        onChanged: (value) => controller.isChecked.value = value!,
                      ),
                      ),
                      Row(
                        children: [
                          Text(
                            "أوافق على شروط ",
                            style: TextStyle(
                              fontFamily: 'AlJazeera',
                              fontSize: 13,
                              fontWeight: FontWeight.bold,
                              color: Colors.black,
                            ),
                          ),

                          InkWell(
                            onTap: (){

                            },
                            child: Text(
                              " الخدمة",
                              style: TextStyle(
                                fontFamily: 'AlJazeera',
                                fontSize: 13,
                                fontWeight: FontWeight.bold,
                                color: Color(0xFF4F46E5),
                              ),
                            ),
                          ),
                          Text(
                            " و",
                            style: TextStyle(
                              fontFamily: 'AlJazeera',
                              fontSize: 13,
                              fontWeight: FontWeight.bold,
                              color: Colors.black,
                            ),
                          ),

                          InkWell(
                            onTap: (){

                            },
                            child: Text(
                              " سياسة الخصوصية",
                              style: TextStyle(
                                fontFamily: 'AlJazeera',
                                fontSize: 13,
                                fontWeight: FontWeight.bold,
                                color: Color(0xFF4F46E5),
                              ),
                            ),
                          ),
                          Text(
                            " الخاصة بـ Alchemy AI.",
                            style: TextStyle(
                              fontFamily: 'AlJazeera',
                              fontSize: 13,
                              fontWeight: FontWeight.bold,
                              color: Colors.black,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              /////
              const SizedBox(height: 20,),
              Obx(() => controller.isLoading.value
                  ? const CircularProgressIndicator()
                  : customGradientButton(
                title: 'إنشاء الحساب',
                onPressed: () {
                  controller.register();
                }
              ),
              ),

              const SizedBox(height: 30,),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  InkWell(
                    onTap: (){
                      Get.off(()=>Loginscreen());
                    },
                    child: const Text(
                      "تسجيل الدخول",
                      style: TextStyle(
                        fontFamily: 'AlJazeera',
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF4F46E5),
                      ),
                    ),
                  ),

                  const Text(
                    " لديك حساب بالفعل؟",
                    style: TextStyle(
                      fontFamily: 'AlJazeera',
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 15,),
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
              const SizedBox(height: 10,),
              Padding(
                padding: const EdgeInsets.only(bottom: 45),
                child: Container(
                  height: 45,
                  width: 320,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(5),
                    color: Colors.white,
                  ),
                  child: InkWell(
                    onTap: (){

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
              ),

            ],
          ),
        ],
      ),
    );
  }
}