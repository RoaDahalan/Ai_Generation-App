import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:generate_ai/Common/Commons.dart';
import 'package:generate_ai/Controller/Ai_Tools_Controllers/Image_To_Prompt_Controller.dart';
import 'package:get/get.dart';

final ImageToPromptController controller = Get.find<ImageToPromptController>();

MediaQueryData mediaQueryData = MediaQuery.of(Get.context!);
double screenWidth = mediaQueryData.size.width;
double screenHeight = mediaQueryData.size.height;

class ImageToPrompt extends StatelessWidget {
  const ImageToPrompt({super.key});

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
                    "محول الصور إلى أوامر الذكاء الاصطناعي",
                    "حوّل صورك إلى أوامر احترافية للذكاء الاصطناعي"
                ),
                const SizedBox(height: 40),

                // استخدام الدالة الجديدة هنا
                toolsPagesImageContainer(
                  // 1. تمرير مربع اختيار الصورة كـ customChild
                  customChild: imagePickerContainer(
                    height: screenHeight*0.282,
                    width: screenWidth*0.935,
                    selectedImage: controller.selectedImage,
                    onTap: () => controller.pickImage(),
                  ),

                  buttonTitle: "توليد الأمر",
                  isLoading: controller.isLoading,
                  progressValue: controller.progressValue,

                  onGeneratePressed: () {
                    controller.generatePrompt();
                  },

                  // 2. تمرير الـ resultContainer المخصص للنتائج
                  resultContainer: resultContainer(
                    isLoading: controller.isLoading,
                    resultText: controller.resultText,
                    // buttonTitle: "الأمر المولد:",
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