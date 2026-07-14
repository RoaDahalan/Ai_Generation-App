import 'package:flutter/material.dart';
import 'package:generate_ai/Services/Auth_Supa.dart';
import 'package:generate_ai/View/LoginScreen.dart';
import 'package:get/get.dart';

class Registercontroller extends GetxController {

  @override
  void onInit() {
    // TODO: implement onInit
    super.onInit();
  }

  final AuthService _authService = AuthService();

  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final passController = TextEditingController();
  final confirmPassController = TextEditingController();

  var isLoading = false.obs;
  var password = "".obs;
  var isChecked = false.obs; // لشروط الخدمة

  bool get hasNumber => password.value.contains(RegExp(r'[0-9]'));
  bool get hasSpecialChar => password.value.contains(RegExp(r'[!@#$%^&*(),.?":{}|<>]'));
  bool get isLongEnough => password.value.length >= 8;

  Future<void> register() async {
    // 1. التحقق من قوة كلمة المرور بناءً على المتغيرات المرصودة (Obs)
    if (!isLongEnough || !hasNumber || !hasSpecialChar) {
      Get.snackbar("تنبيه", "كلمة المرور لا تستوفي الشروط (8 أحرف، رقم، رمز خاص)");
      return;
    }

    // 2. التحقق من تطابق كلمات المرور
    if (passController.text != confirmPassController.text) {
      Get.snackbar("خطأ", "كلمات المرور غير متطابقة");
      return;
    }

    // 3. التحقق من الموافقة على الشروط
    if (!isChecked.value) {
      Get.snackbar("تنبيه", "يجب الموافقة على شروط الخدمة أولاً");
      return;
    }

    try {
      isLoading.value = true;

      await _authService.signUpWithProfile(
        email: emailController.text.trim(),
        password: passController.text.trim(),
        fullName: nameController.text.trim(),
      );

      // هنا نطبق طلبك: التوجيه فوراً لصفحة اللوجن
      Get.snackbar("نجاح", "تم إنشاء الحساب، يرجى تفعيل الإيميل لتتمكن من الدخول");

      // ننتظر ثانية واحدة ليشاهد المستخدم الرسالة ثم نوجهه
      Future.delayed(Duration(seconds: 2), () {
        Get.offAll(() => Loginscreen());
      });

    } catch (e) {
      print("الخطأ الحقيقي القادم من سوبابيس هو: $e");
      // سيظهر لك في الـ Terminal نص مثل: [AuthApiError: Email rate limit exceeded]
      Get.snackbar("فشل التسجيل", e.toString());
    }finally {
      isLoading.value = false;
    }
  }

  @override
  void onClose() {
    // TODO: implement onClose
    super.onClose();
  }
}

