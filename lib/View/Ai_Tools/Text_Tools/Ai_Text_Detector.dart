import 'package:flutter/material.dart';
import 'package:generate_ai/Common/Commons.dart';
import 'package:generate_ai/Controller/Ai_Tools_Controllers/Ai_Text_Detector_Controller.dart';
import 'package:get/get.dart';
import 'package:sleek_circular_slider/sleek_circular_slider.dart';

final AiTextDetectorController controller = Get.find<AiTextDetectorController>();

class AiTextDetector extends StatelessWidget {
  const AiTextDetector({super.key});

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
                    "كاشف نصوص الذكاء الاصطناعي",
                    "تحقق مما إذا كان النص مكتوباً بواسطة الذكاء الاصطناعي أو إنسان"
                ),
                SizedBox(height: 30,),
                toolsPagesContainer(
                    containerController: controller.contentController,
                    buttonTitle: "تحقق من النص",
                    textFieldTitle: "النص المراد فحصه",
                    hintText: "ادخل النص للتحقق من مصدره",
                    isLoading: controller.isLoading,
                    progressValue: controller.progressValue,
                    onGeneratePressed: () {
                      controller.detectText();
                    },
                    resultContainer: resultContainer(
                      isLoading: controller.isLoading,
                      resultText: controller.resultText,
                      score: controller.score,
                    ),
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
  required RxDouble score,
}) {
  return Obx(() {
    if (!isLoading.value && score.value > 0) {

      bool isHighAI = score.value >= 50;
      Color mainColor = isHighAI ? Colors.red.shade600 : Colors.green.shade600;
      Color shadowColor = mainColor.withOpacity(0.15);

      return AnimatedOpacity(
        duration: const Duration(milliseconds: 500),
        opacity: 1.0,
        child: Container(
          width: screenWidth * 0.91,
          margin: const EdgeInsets.only(top: 20, bottom: 20),
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(15),
            boxShadow: [
              BoxShadow(
                color: Colors.grey.withOpacity(0.1),
                spreadRadius: 2,
                blurRadius: 5,
              )
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // 1. عنوان النتيجة
              const Align(
                alignment: Alignment.centerRight,
                child: Text(
                  "النتيجة",
                  style: TextStyle(
                    fontFamily: 'AlJazeera',
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF4F46E5),
                  ),
                ),
              ),
              const SizedBox(height: 25),

              // 2. مؤشر النتيجة الدائري الاحترافي
              SizedBox(
                height: 160,
                width: 160,
                child: SleekCircularSlider(
                  min: 0,
                  max: 100,
                  initialValue: score.value,
                  appearance: CircularSliderAppearance(
                    // --- التعديل هنا: تم حذف السطر المسبب للخطأ ---
                    angleRange: 360,
                    startAngle: 270,
                    size: 160,
                    customColors: CustomSliderColors(
                      progressBarColor: mainColor,
                      trackColor: Colors.grey.shade100,
                      shadowColor: shadowColor,
                      shadowStep: 10,
                      shadowMaxOpacity: 0.1,
                      hideShadow: false,
                      // التأكد من أن مؤشر السحب مخفي تماماً
                      dotColor: mainColor,
                    ),
                    customWidths: CustomSliderWidths(
                      handlerSize: 0, // إخفاء مقبض السحب (يجعله للعرض فقط)
                      progressBarWidth: 14,
                      trackWidth: 14,
                      shadowWidth: 20,
                    ),
                    infoProperties: InfoProperties(
                      mainLabelStyle: TextStyle(
                        fontFamily: 'AlJazeera',
                        fontSize: 34,
                        fontWeight: FontWeight.w900,
                        color: mainColor,
                      ),
                      modifier: (double value) {
                        return '${value.toInt()}%';
                      },
                    ),
                  ),
                  // تعطيل أي تفاعل باللمس
                  onChangeEnd: null,
                  onChangeStart: null,
                  onChange: null,
                ),
              ),
              const SizedBox(height: 25),

              // 3. النص الوصفي (مكتوب بالذكاء الاصطناعي/إنسان)
              Text(
                resultText.value,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontFamily: 'AlJazeera',
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                  color: mainColor,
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