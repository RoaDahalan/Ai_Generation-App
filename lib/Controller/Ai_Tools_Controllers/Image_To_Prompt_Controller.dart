import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

class ImageToPromptController extends GetxController {

  TextEditingController contentController = TextEditingController();


  @override
  void onInit() {
    super.onInit();
  }

  var selectedImage = Rxn<File>(); // متغير لتخزين الصورة المختارة
  var isLoading = false.obs;
  var progressValue = 0.0.obs;
  var resultText = "".obs;

  Future<void> pickImage() async {
    final ImagePicker picker = ImagePicker();
    final XFile? image = await picker.pickImage(source: ImageSource.gallery);
    if (image != null) {
      selectedImage.value = File(image.path);
    }
  }

  Future<void> generatePrompt() async {
    if (selectedImage.value == null) return;

    isLoading.value = true;
    resultText.value = "";

    // في الكنترولر عند التوليد:
    for (int i = 0; i <= 10; i++) {
      await Future.delayed(const Duration(milliseconds: 300));
      progressValue.value = i / 10; // هذه القيم ستجعل النسبة المئوية تظهر بدقة (10%, 20%... 100%)
    }

    resultText.value = "after integration with supabase < the prompt will appears here !!";
    isLoading.value = false;
  }

  @override
  void onClose() {
    super.onClose();
  }

}