import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:generate_ai/Common/Commons.dart';
import 'package:generate_ai/Controller/In_App_Controllers/SupportCommunicate_Controller.dart';
import 'package:get/get.dart';
class Support extends StatelessWidget {
  const Support({super.key});

  @override
  Widget build(BuildContext context) {

    final Supportontroller controller = Get.find<Supportontroller>();
    return Directionality(
      textDirection: TextDirection.ltr,
      child: Scaffold(
        backgroundColor: Colors.white,
        body: Stack(
          children: [
            pageTheme(),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Center(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    const SizedBox(height: 70),
                    Align(
                      alignment: Alignment.topRight,
                      child: Directionality(
                        textDirection: TextDirection.rtl,
                        child: IconButton(
                          onPressed: () => Get.back(),
                          icon: const Icon(CupertinoIcons.back, size: 25, color: Colors.grey),
                        ),
                      ),
                    ),
                    const SizedBox(height: 30),
                    const Text(
                      "كيف يمكننا مساعدتك؟",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontFamily: 'AlJazeera',
                        fontSize: 27,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF4F46E5),
                      ),
                    ),
                    const SizedBox(height: 10),
                    const Text(
                      "نحن هنا لمساعدتك، سنجيب خلال 24 ساعة من استلام طلبك.",
                      style: TextStyle(
                        fontFamily: 'AlJazeera',
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                      ),
                    ),
                    SizedBox(height: 40,),


                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        const Text(
                          "البريد الالكتروني",
                          style: TextStyle(
                            fontFamily: 'AlJazeera',
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                            color: Colors.black87,
                          ),
                        ),
                        SizedBox(height: 10,),
                        customTextField(
                          hintText: "البريد الالكتروني",
                          controller: controller.emailController,
                          suffixIcon: Icon(CupertinoIcons.mail),
                        ),

                        SizedBox(height: 40,),
                        const Text(
                          "الموضوع",
                          style: TextStyle(
                            fontFamily: 'AlJazeera',
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                            color: Colors.black87,
                          ),
                        ),
                        SizedBox(height: 10,),
                        Obx(
                          ()=> customDropdownField(
                              hintText: "الموضوع",
                              items: controller.issuesList ,
                              value: controller.selectedIssue.value,
                            onChanged: (newValue) {
                              controller.selectedIssue.value = newValue;
                            },
                          ),
                        ),

                        SizedBox(height: 40,),
                        const Text(
                          "الرسالة",
                          style: TextStyle(
                            fontFamily: 'AlJazeera',
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                            color: Colors.black87,
                          ),
                        ),
                        SizedBox(height: 10,),
                        customTextField(
                            hintText: "...اكتب رسالتك هنا بالتفصيل",
                            controller: controller.topicController,
                            height: 150,
                            maxLines: 5,
                            keyboardType: TextInputType.multiline,
                        ),
                      ],
                    ),

                    SizedBox(height: 35,),
                    customGradientButton(
                      title: "ارسال الرسالة",
                      onPressed: (){
                        // Get.to(()=>Support());
                      },
                      width: 209,
                      height: 33,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

////////////////////////////////////////////////////////////////////////////////
Widget customDropdownField({
  required String hintText,
  required List<String> items, // قائمة الخيارات
  required String? value,      // القيمة المختارة حالياً
  required Function(String?) onChanged, // ماذا يحدث عند الاختيار
  Widget? prefixIcon,
}) {
  return Container(
    width: 380,
    height: 45,
    decoration: BoxDecoration(
      color: const Color(0x124F46E5), // لون الخلفية (7% شفافية)
      borderRadius: BorderRadius.circular(8), // حواف دائرية خفيفة لمظهر عصري
      border: Border.all(
        color: const Color(0x214F46E5), // لون الحدود (14% شفافية)
        width: 1,
      ),
    ),
    child: DropdownButtonHideUnderline( // لإخفاء الخط السفلي الافتراضي
      child: DropdownButton<String>(
        value: value,
        alignment: Alignment.centerRight,
        hint: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: Text(hintText, style: const TextStyle(fontSize: 14, color: Colors.grey)),
        ),
        isExpanded: true, // ليأخذ العرض كاملاً
        icon: const Padding(
          padding: EdgeInsets.symmetric(horizontal: 12),
          child: Icon(CupertinoIcons.chevron_down, color: Colors.grey),
        ),
        items: items.map((String item) {
          return DropdownMenuItem<String>(
            value: item,
            child: Align(
              alignment: Alignment.centerRight, // لضمان اتجاه النص العربي
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                child: Text(item, style: const TextStyle(fontSize: 14)),
              ),
            ),
          );
        }).toList(),
        onChanged: onChanged,
        // إضافة الأيقونة في البداية إذا وجدت
        // prefixIcon: prefixIcon,
      ),
    ),
  );
}