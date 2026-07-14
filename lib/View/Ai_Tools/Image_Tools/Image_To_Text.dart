import 'package:flutter/cupertino.dart'; // تأكدي من هذا الاستيراد
import 'package:flutter/material.dart';
import 'package:generate_ai/Common/Commons.dart';
import 'package:get/get.dart';
import '../../../Controller/Ai_Tools_Controllers/Image_To_Text_Controller.dart';

final ImageToTextController controller = Get.find<ImageToTextController>();

MediaQueryData mediaQueryData = MediaQuery.of(Get.context!);
double screenWidth = Get.width;
double screenHeight = Get.height;

class ImageToText extends StatelessWidget {
  const ImageToText({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        alignment: Alignment.center,
        children: [
          pageTheme(),
          Padding(
            padding: const EdgeInsets.all(12),
            child: ListView(
              scrollDirection: Axis.vertical,
              children: [
                toolsPagesHead(
                    "تحويل الصورة الى نص",
                    "استخراج النص من الصور باستخدام الذكاء الاصطناعي"
                ),
                const SizedBox(height: 40),

                // --- التعديل الجوهري هنا ---
                toolsPagesImageContainer(
                  buttonTitle: 'استخراج النص',
                  isLoading: controller.isLoading,
                  progressValue: controller.progressValue,
                  onGeneratePressed: () {
                    controller.generatePrompt();
                  },

                  // 1. تمرير مربع اختيار الصورة كـ customChild هنا
                  customChild: imagePickerContainer(
                    // استخدمي الأبعاد المناسبة (نفس القيم من ImageToPrompt مثلاً)
                    height: screenHeight * 0.282,
                    width: screenWidth * 0.935,
                    selectedImage: controller.selectedImage,
                    onTap: () => controller.pickImage(),
                  ),

                  // 2. تمرير الـ resultContainer لعرض النتيجة
                  resultContainer: resultContainer(
                    isLoading: controller.isLoading,
                    resultText: controller.resultText,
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
  // required RxDouble score, // إذا كنتِ تستخدمين السكور
}) {
  return Obx(() {
    if (!isLoading.value && resultText.value.isNotEmpty) {
      return AnimatedOpacity(
        duration: const Duration(milliseconds: 400),
        opacity: 1.0,
        child: Container(
          width: screenWidth * 0.91, // نفس العرض المعتاد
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
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text("الأمر المحسّن", style: TextStyle(fontFamily: 'AlJazeera', fontSize: 13, fontWeight: FontWeight.bold, color: CupertinoColors.systemGrey)),
                  Row(
                    children: [
                      IconButton(icon: const Icon(CupertinoIcons.share_up, size: 20, color: Color(0xFF4F46E5)), onPressed: () {}),
                      IconButton(icon: const Icon(CupertinoIcons.doc_on_doc, size: 20, color: Color(0xFF4F46E5)), onPressed: () {}),
                    ],
                  ),
                ],
              ),
              const Divider(height: 15),
              Text(resultText.value, style: const TextStyle(fontFamily: 'AlJazeera', fontSize: 14, color: Colors.black87, height: 1.5)),
            ],
          ),
        ),
      );
    }
    return const SizedBox.shrink();
  });
}
