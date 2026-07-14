import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:generate_ai/Common/Commons.dart';
import 'package:generate_ai/Controller/In_App_Controllers/CommonQuestions_Controller.dart';
import 'package:generate_ai/View/In_App/Profile_Screens/Support.dart';
import 'package:get/get.dart';

class CommonquestionsPage extends StatelessWidget {
  const CommonquestionsPage({super.key});

  @override
  Widget build(BuildContext context) {
    // استخدام put لضمان عمل الكنترولر فور دخول الصفحة
    final CommonquestionsController controller = Get.find<CommonquestionsController>();

    return Scaffold(
      backgroundColor: Colors.white,
      body: Directionality(
        textDirection: TextDirection.rtl,
        child: Stack(
          children: [
            pageTheme(),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Center(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    const SizedBox(height: 50),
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
                    const SizedBox(height: 25),
                    const Text(
                      "كيف يمكننا مساعدتك؟",
                      style: TextStyle(
                        fontFamily: 'AlJazeera',
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF4F46E5),
                      ),
                    ),
                    const SizedBox(height: 20),

                    // 1. خانة البحث
                    Container(
                      decoration: BoxDecoration(
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.05),
                            blurRadius: 10,
                            offset: const Offset(0, 5),
                          )
                        ],
                      ),
                      child: TextField(
                        controller: controller.searchController,
                        textAlign: TextAlign.right,
                        textDirection: TextDirection.rtl,
                        onChanged: (value) => controller.filterFaqs(value),
                        decoration: InputDecoration(
                          hintText: "ابحث عن سؤالك...",
                          prefixIcon: const Icon(CupertinoIcons.search, color: Color(0xFF4F46E5)),
                          filled: true,
                          fillColor: Colors.white,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide.none,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 30),

                    // 2. أزرار الفلترة
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: ["الكل", "الاشتراكات", "الميزات التقنية"].map((cat) {
                        return Obx(() => GestureDetector(
                          onTap: () => controller.selectedCategory.value = cat,
                          child: Container(
                            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                            margin: const EdgeInsets.symmetric(horizontal: 4),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(12),
                              color: controller.selectedCategory.value == cat
                                  ? const Color(0xFF4F46E5)
                                  : Colors.grey[100],
                            ),
                            child: Text(
                              cat,
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 14,
                                color: controller.selectedCategory.value == cat
                                    ? Colors.white
                                    : Colors.grey,
                              ),
                            ),
                          ),
                        ));
                      }).toList(),
                    ),
                    const SizedBox(height: 30),

                    // 3. قائمة الأسئلة (استخدام Expanded داخل Column هو الصحيح)
                    Expanded(
                      child: Obx(() => ListView.builder(
                        padding: const EdgeInsets.only(bottom: 10),
                        itemCount: controller.displayedFaqs.length,
                        itemBuilder: (context, index) {
                          final faq = controller.displayedFaqs[index];
                          return _buildFaqItem(faq['question']!, faq['answer']!);
                        },
                      )),
                    ),

                    // زر الدعم الفني في الأسفل
                    Padding(
                      padding: const EdgeInsets.only(bottom: 20),
                      child: communicateWithSupport(),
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

// ويدجت السؤال المفرد
Widget _buildFaqItem(String question, String answer) {
  return Card(
    margin: const EdgeInsets.only(bottom: 15),
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
    elevation: 1,
    color: const Color(0xFFF9F9F9),
    child: ExpansionTile(
      title: Text(
        question,
        style: const TextStyle(fontFamily: 'AlJazeera', fontSize: 14, fontWeight: FontWeight.bold),
      ),
      leading: const Icon(CupertinoIcons.conversation_bubble, color: Color(0xFF4F46E5)),
      trailing: Directionality(
          textDirection: TextDirection.ltr,
          child: const Icon(CupertinoIcons.back, color: Colors.grey)),
      children: [
        Padding(
          padding: const EdgeInsets.all(16.0),
          child: Text(
            answer,
            style: const TextStyle(fontFamily: 'AlJazeera', fontSize: 13, color: Colors.black54),
          ),
        ),
      ],
    ),
  );
}

// ويدجت التواصل مع الدعم
Widget communicateWithSupport() {
  return Padding(
    padding: const EdgeInsets.only(bottom: 120),
    child: Container(
      width: 360,
      height: 205,
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15),
        color: const Color(0xFFF5F5F5),
        border: Border.all(color: Colors.grey.shade200),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.3),
            spreadRadius: 2,
            blurRadius: 3,
            offset: const Offset(0, 3),
          )
        ]
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          const Text(
            "لم تجد إجابتك؟",
            style: TextStyle(
                fontFamily: 'AlJazeera',
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Color(0xFF4F46E5)),
          ),
          // const SizedBox(height: 5),
          const Text(
            "فريق الدعم الفني لدينا جاهز لمساعدتك على مدار الساعة في أي وقت.",
            textAlign: TextAlign.center,
            style: TextStyle(
                fontFamily: 'AlJazeera',
                fontSize: 18,
                color: Colors.black87),
          ),
          // const SizedBox(height: 10),
          customGradientButton(
              title: "تواصل مع الدعم",
              onPressed: (){
                Get.to(()=>Support());
              },
            width: 209,
            height: 33,
          ),
        ],
      ),
    ),
  );
}