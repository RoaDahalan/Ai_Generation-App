import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:generate_ai/Services/Auth_Supa.dart';
import 'package:get/get.dart';

class Logincontroller extends GetxController {

  @override
  void onInit() {
    // TODO: implement onInit
    super.onInit();
  }

  // تعريف الخدمات
  final AuthService _authService = AuthService();

  final emailController = TextEditingController();
  final passController = TextEditingController();
  var isLoading = false.obs;

  Future<void> login() async {
    // 1. التحقق من الحقول قبل أي شيء
    if (emailController.text.trim().isEmpty || passController.text.trim().isEmpty) {
      Get.snackbar(
          "تنبيه",
          "يرجى إدخال البريد الإلكتروني وكلمة المرور",
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.red.withOpacity(0.8),
          colorText: Colors.white
      );
      return; // التوقف هنا وعدم تكملة الكود
    }

    try {
      isLoading.value = true;

      final response = await _authService.signIn(
        emailController.text.trim(),
        passController.text.trim(),
      );

      if (response.user != null) {
        Get.offAllNamed('/navigation');
      }
    } catch (e) {
      Get.snackbar("خطأ", "البيانات المدخلة غير صحيحة");
    } finally {
      isLoading.value = false;
    }
  }

///////////////////
  // login with controller
  Future<void> loginWithGoogle() async {
    try {
      isLoading.value = true;
      await _authService.signInWithGoogle();
      // ملاحظة: سوبابيس سيتولى عملية التوجيه للمتصفح ثم العودة للتطبيق
    } catch (e) {
      Get.snackbar("خطأ", "فشل تسجيل الدخول بواسطة جوجل");
    } finally {
      isLoading.value = false;
    }
  }


  @override
  void onClose() {
    // TODO: implement onClose
    super.onClose();
  }

}