import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:generate_ai/Common/Commons.dart';
import 'package:generate_ai/Controller/Ai_Tools_Controllers/TextChecker_Controller.dart';
import 'package:get/get.dart';

final TextcheckerController controller = Get.find<TextcheckerController>();

class PromptChecking extends StatelessWidget {
  const PromptChecking({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        alignment: Alignment.center,
        children: [
          pageTheme(),
          Padding(
            padding: EdgeInsetsGeometry.all(12),
            child: ListView(
              scrollDirection: Axis.vertical,
              children: [
                toolsPagesHead(
                    "فحص أوامر الذكاء الاصطناعي",
                    "تحقق من جودة أوامر الذكاء الاصطناعي وحدد نقاط القوة والضعف فيها"
                ),
                SizedBox(height: 30,),
                toolsPagesContainer(
                    containerController: controller.contentController,
                    buttonTitle: "فحص الامر",
                    textFieldTitle: "",
                    hintText: "أدخل الأمر الذي تريد فحصه للتأكد من جودته ومعرفة نقاط ضعفه (حد أقصى 2000 حرف)...",
                    isLoading: controller.isLoading,
                    progressValue: controller.progressValue,
                    onGeneratePressed: () {
                      controller.generatePrompt();
                    },
                    resultContainer: resultContainer(
                        isLoading: controller.isLoading,
                        resultText: controller.resultText,
                        buttonTitle: "نتائج الفحص:",
                        strengthScore: controller.strengthScore,
                    )
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

Widget resultContainer({
  required RxBool isLoading,
  required RxString resultText,
  required String buttonTitle,
  required RxDouble strengthScore,
}) {
  return Obx(() {
    if (!isLoading.value && resultText.value.isNotEmpty) {

      // حساب اللون المتدرج كما هو (أحمر -> أصفر -> أخضر)
      Color meterColor = Color.lerp(Colors.red, Colors.green, strengthScore.value) ?? Colors.green;

      // تحويل القيمة العشرية إلى تقييم نصي باللغة العربية
      String qualityText;
      double score = strengthScore.value;

      if (score >= 0.85) {
        qualityText = "ممتاز";
      } else if (score >= 0.70) {
        qualityText = "جيد جداً";
      } else if (score >= 0.50) {
        qualityText = "مقبول";
      } else {
        qualityText = "سيء";
      }

      return AnimatedOpacity(
        duration: const Duration(milliseconds: 400),
        opacity: 1.0,
        child: Container(
          width: screenWidth * 0.91,
          margin: const EdgeInsets.only(top: 20),
          padding: const EdgeInsets.all(15),
          decoration: BoxDecoration(
            color: const Color(0xFFF8FAFC),
            borderRadius: BorderRadius.circular(15),
            border: Border.all(color: Colors.grey.shade200),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // شريط الأزرار العلوي (نسخ ومشاركة)
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    buttonTitle,
                    style: const TextStyle(fontFamily: 'AlJazeera', fontSize: 13, fontWeight: FontWeight.bold, color: Colors.grey),
                  ),
                  Row(
                    children: [
                      IconButton(
                        icon: const Icon(CupertinoIcons.share_up, size: 20, color: Color(0xFF4F46E5)),
                        onPressed: () {},
                      ),
                      IconButton(
                        icon: const Icon(CupertinoIcons.doc_on_doc, size: 20, color: Color(0xFF4F46E5)),
                        onPressed: () {},
                      ),
                    ],
                  )
                ],
              ),
              const Divider(height: 15),
              // النص المولد / نتيجة الفحص
              Text(
                resultText.value,
                style: const TextStyle(
                  fontFamily: 'AlJazeera',
                  fontSize: 14,
                  color: Colors.black87,
                  height: 1.5,
                ),
              ),
              const SizedBox(height: 15),
              // التعديل الجديد: عرض جودة الأمر كنص ملوّن بدلاً من النسبة المئوية
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    "مستوى جودة الأمر",
                    style: TextStyle(fontFamily: 'AlJazeera', fontSize: 13, fontWeight: FontWeight.bold, color: Colors.black87),
                  ),
                  Text(
                    qualityText, // هنا يظهر (ممتاز، جيد جداً، مقبول، سيء) تلقائياً
                    style: TextStyle(
                      fontFamily: 'AlJazeera',
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: meterColor, // يأخذ نفس لون مؤشر الشريط
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),

              // تصميم شريط التقدم المرئي (يبقى كما هو ليعطي تلميحاً بصرياً لطيفاً)
              Container(
                height: 8,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.grey.shade200,
                  borderRadius: BorderRadius.circular(10),
                ),
                alignment: Alignment.centerRight, // ليدعم الواجهة العربية RTL
                child: FractionallySizedBox(
                  widthFactor: strengthScore.value, // يملأ الشريط حسب النسبة الرقمية (مثلاً 0.85)
                  child: Container(
                    decoration: BoxDecoration(
                      color: meterColor,
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      );
    }
    return const SizedBox.shrink();
  });
}