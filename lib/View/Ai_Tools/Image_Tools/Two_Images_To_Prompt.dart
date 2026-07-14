import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:generate_ai/Common/Commons.dart';
import 'package:generate_ai/Controller/Ai_Tools_Controllers/Two_Images_Prompt_Controller.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';


final TwoImagesPromptController controller = Get.find<TwoImagesPromptController>();

MediaQueryData mediaQueryData = MediaQuery.of(Get.context!);
double screenWidth = mediaQueryData.size.width;
double screenHeight = mediaQueryData.size.height;

class TwoImagesToPrompt extends StatelessWidget {
  const TwoImagesToPrompt({super.key});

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
                    "دمج صورتين في أمر",
                    "ادمج عناصر من صورتين مختلفتين لإنشاء أوامر إبداعية لتوليد الصور بالذكاء الاصطناعي"
                ),
                const SizedBox(height: 40),

                toolsPagesTwoImageContainer(
                  customChild: twoImagesPickerRow(
                    image1: controller.image1,
                    image2: controller.image2,
                    onTap1: () => controller.pickImage(true),
                    onTap2: () => controller.pickImage(false),
                  ),
                  textController: controller.contentController, // إضافة التكست فيلد
                  buttonTitle: "توليد الأمر",
                  isLoading: controller.isLoading,
                  progressValue: controller.progressValue,
                  onGeneratePressed: () => controller.generatePrompt(),
                ),
                SizedBox(height: 20,),
                resultContainer(
                  isLoading: controller.isLoading,
                  resultText: controller.resultText,
                ),
              ]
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