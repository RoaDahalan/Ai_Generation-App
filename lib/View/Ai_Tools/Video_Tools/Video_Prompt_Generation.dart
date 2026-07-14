import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:generate_ai/Common/Commons.dart';
import 'package:generate_ai/Controller/Ai_Tools_Controllers/VideoPrompt_Controller.dart';
import 'package:get/get.dart';

final VideopromptController controller = Get.find<VideopromptController>();


class VideoPromptGeneration extends StatelessWidget {
  const VideoPromptGeneration({super.key});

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
                    "توليد أوامر الفيديوهات ـ VEO3",
                    "حوّل أفكارك إلى أوامر احترافية لتوليد مقاطع الفيديو"
                ),
                SizedBox(height: 30,),
                toolsPagesContainer(
                    containerController: controller.contentController,
                    buttonTitle: 'توليد أمر الفيديو',
                    textFieldTitle:"يرجى وصف فكرتك بشكل واضح، وذكر مقاس الفيديو المطلوب ، بالإضافة إلى تحديد الجمهور المستهدف بدقة. مثال : رائد فضاء ينطلق في رحلة إستكشاف إلى القمر ، فيديو عمودي لمنصة تيك توك لعشاق الفضاء والأجرام السماوية",
                    hintText: "صف الفيديو الذي تريد إنشاؤه",
                    isLoading: controller.isLoading,
                    progressValue: controller.progressValue, // تمرير الـ RxDouble هنا
                    onGeneratePressed: () {
                      controller.generatePrompt();
                    },
                    resultContainer: resultContainer(
                      isLoading: controller.isLoading,
                      resultText: controller.resultText,
                      buttonTitle: "أمر الفيديو المقترح:",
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