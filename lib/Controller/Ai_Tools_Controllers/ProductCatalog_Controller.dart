import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

class ProductcatalogController extends GetxController {

  @override
  void onInit() {
    // TODO: implement onInit
    super.onInit();
    contentController = TextEditingController();
  }
  var image1 = Rxn<File>();
  var contentController = TextEditingController();

  var isLoading = false.obs;
  var progressValue = 0.0.obs;
  var resultText = "".obs;


  Future<void> pickImage(bool isFirst) async {
    final ImagePicker picker = ImagePicker();
    final XFile? image = await picker.pickImage(source: ImageSource.gallery);
    if (image != null) {
      if (isFirst) {
        image1.value = File(image.path);
      }
    }
  }

  Future<void> generatePrompt() async {
    // التحقق من وجود الصورتين قبل البدء
    if (image1.value == null) {
      Get.snackbar("تنبيه", "الرجاء اختيار الصورة أولاً");
      return;
    }

    isLoading.value = true;
    progressValue.value = 0.0;
    resultText.value = "";

    // محاكاة عملية المعالجة (نفس المنطق السابق)
    for (int i = 1; i <= 10; i++) {
      await Future.delayed(const Duration(milliseconds: 300));
      progressValue.value = i / 10;
    }

    // هنا سيتم دمج المنطق الخاص بك لاحقاً (Supabase أو API)
    resultText.value = "تم توليد معلومات المنتج بناءً على الصورة والنص الإضافي: ${contentController.text}";

    isLoading.value = false;
  }

  @override
  void onClose() {
    // contentController.dispose();
    super.onClose();
  }
}