import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:generate_ai/Common/Commons.dart';
import 'package:generate_ai/Controller/Ai_Tools_Controllers/NanoPanana_Controller.dart';
import 'package:get/get.dart';

final NanopananaController controller = Get.find<NanopananaController>();

class NanobananaPromptGenerator extends StatelessWidget {
  const NanobananaPromptGenerator({super.key});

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
                    "مُوَلِّد أوامر نانو بنانا",
                  "قم بإنشاء أوامر احترافية ومتقدمة باستخدام تقنية نانو بنانا المتطورة"
                ),
                SizedBox(height: 30,),
                toolsPagesContainer(
                    containerController: controller.contentController,
                    buttonTitle: "توليد الأمر",
                    textFieldTitle: "",
                    hintText: "صف الصورة التي تريد انشائها...",
                    isLoading: controller.isLoading,
                    progressValue: controller.progressValue,
                    onGeneratePressed: () {
                      controller.generatePrompt();
                    },
                    resultContainer: resultContainer(
                      isLoading: controller.isLoading,
                      resultText: controller.resultText,
                      buttonTitle: "نتائج الفحص:",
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
}) {
  return Obx(() {
    if (!isLoading.value && resultText.value.isNotEmpty) {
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
                    style: const TextStyle(fontFamily: 'AlJazeera', fontSize: 13, fontWeight: FontWeight.bold, color: Color(0xFF4F46E5)),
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
            ],
          ),
        ),
      );
    }
    return const SizedBox.shrink();
  });
}
