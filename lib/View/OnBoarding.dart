import 'package:generate_ai/Common/Commons.dart';
import 'package:generate_ai/View/LoginScreen.dart';
import 'package:generate_ai/main.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:generate_ai/Controller/OnBoardingController.dart';

// لسا ما شغلت زر اللغة

class Onboarding extends StatelessWidget {
  Onboarding({super.key});

  final Onboardingcontroller controller = Get.put(Onboardingcontroller());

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
            children: [
              const SizedBox(height: 35,),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  TextButton(
                    onPressed: () async{
                      Get.off(() => Loginscreen());
                      await prefs?.setBool(Onboardingcontroller.prefBoardingComplete, true);
                    },
                    child: const Text(
                      "تخطي",
                      style: TextStyle(
                        fontFamily: 'AlJazeera',
                        color: Color(0xFF9590EF),
                        fontSize: 16,
                      ),
                    ),
                  ),
                  TextButton(
                    onPressed: (){

                    },
                    child: const Text("English",
                      style: TextStyle(
                          fontFamily: 'AlJazeera',
                          fontWeight: FontWeight.w500,
                          color: Color(0xFF9590EF)),),
                  ),
                ],
              ),
              // منطقة الصفحات (تأخذ المساحة المتبقية)
              Expanded(
                child: PageView.builder(
                  controller: controller.pageController,
                  itemCount: controller.pages.length,
                  onPageChanged: (index) => controller.currentPage.value = index,
                  itemBuilder: (context, index) {
                    return controller.pages[index];
                  },
                ),
              ),

              // المؤشرات والزر
              Padding(
                padding: const EdgeInsets.only(bottom: 30),
                child: Column(
                  children: [
                    // المؤشرات (Dots)
                    Obx(() => Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: List.generate(
                        controller.pages.length,
                            (i) => AnimatedContainer(
                          duration: const Duration(milliseconds: 300),
                          margin: const EdgeInsets.only(left: 8),
                          height: 8,
                          width: controller.currentPage.value == i ? 30 : 12,
                          decoration: BoxDecoration(
                            color: controller.currentPage.value == i
                                ? const Color(0xFF4F46E5)
                                : Colors.grey.shade300,
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                      ),
                    )),

                    const SizedBox(height: 30),


                    // زر "التالي"
                    Container(
                      width: 340, // تقليل العرض قليلاً ليناسب الشاشات الصغيرة
                      height: 55,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(25),
                        gradient: const LinearGradient(
                          begin: Alignment.centerLeft,
                          end: Alignment.centerRight,
                          colors: [
                            Color(0xFF4F46E5),
                            Color(0xFF9590EF),
                          ],
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: const Color(0xFF9590EF).withOpacity(0.25),
                            blurRadius: 20, // تقليل القيمة من 100 لجعل الظل واقعياً
                            spreadRadius: 2,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: ElevatedButton(
                        onPressed: () {
                          controller.nextPage(); // تم إضافة الأقواس للاستدعاء
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.transparent,
                          shadowColor: Colors.transparent,
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(25)),
                        ),
                        child: const Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              "التالي",
                              style: TextStyle(
                                fontFamily: 'AlJazeera',
                                color: Colors.white,
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            SizedBox(width: 10),
                            Icon(Icons.arrow_forward, color: Colors.white, size: 25),
                          ],
                        ),
                      ),
                    ),
                  ],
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