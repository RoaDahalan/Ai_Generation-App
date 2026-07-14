import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AiTextDetectorController extends GetxController {

  TextEditingController contentController = TextEditingController();

  // 1. متغيرات الحالة
  var isLoading = false.obs;
  var progressValue = 0.0.obs;

  // 2. المتغيرات التي ستظهر في الدائرة
  // score يجب أن يكون رقماً من 0 إلى 100
  var score = 0.0.obs;
  var resultText = "".obs;

  // 3. دالة الفحص (تم تحديثها لتناسب التصميم الجديد)
  Future<void> detectText() async {
    if (contentController.text.isEmpty) {
      Get.snackbar("تنبيه", "الرجاء إدخال النص للفحص");
      return;
    }

    progressValue.value = 0.0; // تصفير شريط التحميل

    // محاكاة شريط التحميل
    for (int i = 1; i <= 10; i++) {
      await Future.delayed(const Duration(milliseconds: 300));
      progressValue.value = i / 10;
    }


    // تصفير القيم قبل البدء
    isLoading.value = true;
    score.value = 0.0;
    resultText.value = "";

    // محاكاة عملية الفحص (استبدلي هذا الجزء بطلب الـ API الحقيقي لاحقاً)
    await Future.delayed(const Duration(seconds: 2));

    // --- هنا المنطق البرمجي للنتيجة ---
    // مثال: افترضي أن الـ API أعاد نسبة 85%
    double mockResult = 80.0;

    // تحديث النتيجة
    score.value = mockResult;

    if (score.value >= 50) {
      resultText.value = "مكتوب بالذكاء الاصطناعي";
    } else {
      resultText.value = "مكتوب بواسطة إنسان";
    }

    isLoading.value = false;
  }

  @override
  void onClose() {
    // contentController.dispose();
    super.onClose();
  }
}