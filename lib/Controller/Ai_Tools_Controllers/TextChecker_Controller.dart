import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

class TextcheckerController extends GetxController {

  TextEditingController contentController = TextEditingController();

  // متغيرات الحالة التفاعلية
  var isLoading = false.obs;
  var progressValue = 0.0.obs;
  var resultText = "".obs;
  var strengthScore = 0.0.obs; // متغير قوة النص

  @override
  void onInit() {
    super.onInit();
  }

  // دالة توليد الأمر وفحص النص
  Future<void> generatePrompt() async {
    if (contentController.text.isEmpty) {
      Get.snackbar("تنبيه", "الرجاء كتابة الفكرة أولاً");
      return;
    }

    isLoading.value = true; // تشغيل اللودينج
    resultText.value = "";  // تصفير النتيجة السابقة
    strengthScore.value = 0.0; // تصفير العداد القديم لقوة النص
    progressValue.value = 0.0; // تصفير شريط التحميل

    // محاكاة شريط التحميل
    for (int i = 1; i <= 10; i++) {
      await Future.delayed(const Duration(milliseconds: 300));
      progressValue.value = i / 10;
    }

    // --- هنا نضع النتائج بعد انتهاء المعالجة ---

    // 1. النتيجة النصية
    resultText.value = "after integration with supabase < the prompt will appears here !!";

    // 2. نتيجة قوة النص (هنا نعطي القيمة 85%)
    strengthScore.value = 0.85;

    isLoading.value = false; // إيقاف اللودينج وإظهار كونتينر النتيجة
  }

  @override
  void onClose() {
    super.onClose();
  }
}