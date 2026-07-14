import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:generate_ai/Common/Commons.dart';
import 'package:generate_ai/Controller/Ai_Tools_Controllers/PromptGeneration_Controller.dart';
import 'package:get/get.dart';

final PromptgenerationController controller = Get.find<PromptgenerationController>();

class PromptGeneration extends StatelessWidget {
  const PromptGeneration({super.key});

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
                    "توليد أوامر الذكاء الاصطناعي",
                    "حوّل أفكارك إلى أوامر احترافية للذكاء الاصطناعي"
                ),
                SizedBox(height: 30,),

                toolsPagesContainer(
                  showOptions: true,
                  containerController: controller.contentController,
                  buttonTitle: 'توليد الأمر',
                  textFieldTitle: "أدخل أفكارك الأولية مع التفاصيل ودع مولد الأوامر يفاجئك",
                  hintText: "اكتب فكرتك هنا...سنحولها الى امر احترافي",
                  isLoading: controller.isLoading,
                  progressValue: controller.progressValue, // تمرير الـ RxDouble هنا
                  onGeneratePressed: () {
                    controller.generatePrompt();
                  },
                  resultContainer: resultContainer(
                      isLoading: controller.isLoading,
                      resultText: controller.resultText,
                      buttonTitle: "الأمر المقترح:",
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


Widget resultContainer(
{
  required RxBool isLoading,              // مراقبة حالة التحميل
  required RxString resultText,
  required String buttonTitle,
}
    ){
  return
    // . كونتينر النتيجة السفلي
    Obx(() {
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
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                     Text(
                      buttonTitle,
                      style: TextStyle(fontFamily: 'AlJazeera', fontSize: 13, fontWeight: FontWeight.bold, color: Colors.grey),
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
                const Divider(height: 10),
                const SizedBox(height: 5),
                Text(
                  resultText.value,
                  style: const TextStyle(
                    fontFamily: 'AlJazeera',
                    fontSize: 14,
                    color: Colors.black87,
                    height: 1.5,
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