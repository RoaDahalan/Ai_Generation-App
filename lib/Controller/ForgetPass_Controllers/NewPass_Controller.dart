import 'package:flutter/material.dart';
import 'package:generate_ai/Services/Auth_Supa.dart';
import 'package:generate_ai/View/ForgetPass_Pages/ForgetPass_Two.dart';
import 'package:generate_ai/View/ForgetPass_Pages/NewPass_Screen.dart';
import 'package:generate_ai/View/ForgetPass_Pages/NewPass_Boarding.dart';
import 'package:get/get.dart';

class NewpassController extends GetxController {
  final AuthService _authService = AuthService();

  // الكنترولرز الخاصة بالحقول
  final emailController = TextEditingController(); // لصفحة ForgetpassOne
  final passController = TextEditingController();  // لصفحة NewpassScreen
  final confirmPassController = TextEditingController();

  var email = "".obs; // لحفظ الإيميل لاستخدامه في التحقق
  var password = "".obs;
  var isLoading = false.obs;

  // شروط كلمة المرور
  bool get hasNumber => password.value.contains(RegExp(r'[0-9]'));
  bool get hasSpecialChar => password.value.contains(RegExp(r'[!@#$%^&*(),.?":{}|<>]'));
  bool get isLongEnough => password.value.length >= 8;

  // 1. إرسال الرمز (OTP)
  Future<void> sendOtpCode() async {
    if (emailController.text.isEmpty) {
      Get.snackbar("تنبيه", "يرجى إدخال البريد الإلكتروني");
      return;
    }
    try {
      isLoading.value = true;
      await _authService.sendOTP(emailController.text.trim());
      email.value = emailController.text.trim(); // حفظ الإيميل للخطوة التالية
      Get.to(() => const ForgetpassTwo());
    } catch (e) {
      Get.snackbar("خطأ", "فشل إرسال الرمز: $e");
    } finally {
      isLoading.value = false;
    }
  }

  // 2. التحقق من الرمز (OTP)
  Future<void> verifyOtpCode(String pin) async {
    try {
      isLoading.value = true;
      bool success = await _authService.verifyOTP(email.value, pin);
      if (success) {
        Get.off(() => NewpassScreen());
      } else {
        Get.snackbar("خطأ", "الرمز غير صحيح");
      }
    } catch (e) {
      Get.snackbar("خطأ", "حدث خطأ أثناء التحقق");
    } finally {
      isLoading.value = false;
    }
  }

  // 3. تغيير كلمة المرور النهائية
  Future<void> changePassword() async {
    if (!isLongEnough || !hasNumber || !hasSpecialChar) {
      Get.snackbar("خطأ", "كلمة المرور لا تستوفي الشروط");
      return;
    }
    if (passController.text != confirmPassController.text) {
      Get.snackbar("خطأ", "كلمات المرور غير متطابقة");
      return;
    }

    try {
      isLoading.value = true;
      await _authService.updatePassword(passController.text);
      Get.to(() => const NewpassBoarding());
    } catch (e) {
      Get.snackbar("خطأ", "فشل تحديث كلمة المرور: $e");
    } finally {
      isLoading.value = false;
    }
  }
}