import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

class PromptgenerationController extends GetxController {

  TextEditingController contentController = TextEditingController();

  @override
  void onInit() {
    // TODO: implement onInit
    super.onInit();
  }


  // متغيرات الحالة التفاعلية
  var isLoading = false.obs;
  var resultText = "".obs;
  var progressValue = 0.0.obs;

  // دالة محاكاة توليد الأمر (تستبدل لاحقاً بطلب الـ API أو السوبابيس)
  Future<void> generatePrompt() async {
    if (contentController.text.isEmpty) {
      Get.snackbar("تنبيه", "الرجاء كتابة الفكرة أولاً");
      return;
    }

    isLoading.value = true; // تشغيل اللودينج (يكبر الصندوق ويظهر الشريط)
    resultText.value = "";  // تصفير النتيجة السابقة

    // محاكاة انتظار الـ API لمدة 3 ثوانٍ
    await Future.delayed(const Duration(seconds: 3));


    for (int i=1 ; i <= 10 ; i++) {
      await Future.delayed(const Duration(milliseconds: 300));
      progressValue.value = i / 10; // تزيد بمقدار 0.1 كل خطوة (10%, 20%...)
    }

    // النتيجة الراجعة (مثال تجريبي)
    resultText.value = "after integration with supabase < the prompt will appears here !!";

    isLoading.value = false; // إيقاف اللودينج (يختفي الشريط ويظهر كونتينر النتيجة)
  }

  @override
  void onClose() {
    super.onClose();
  }

}