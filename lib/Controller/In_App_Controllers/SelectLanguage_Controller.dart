import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SelectlanguageController extends GetxController {

  // القيمة الحالية للغة (افتراضياً لغة الجهاز أو العربية)
  var selectedLanguage = 'ar'.obs;

  @override
  void onInit() {
    super.onInit();
    loadLanguage(); // تحميل اللغة المحفوظة فور تشغيل الكنترولر
  }

  // دالة لحفظ اللغة في الذاكرة وتغيير لغة التطبيق
  void changeLanguage(String langCode) async {
    selectedLanguage.value = langCode;

    // تغيير لغة الواجهة في GetX
    var locale = Locale(langCode);
    Get.updateLocale(locale);

    // حفظ الخيار في الذاكرة (Shared Preferences)
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setString('lang', langCode);
  }

  // دالة لتحميل اللغة عند فتح التطبيق
  void loadLanguage() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? lang = prefs.getString('lang');
    if (lang != null) {
      selectedLanguage.value = lang;
      Get.updateLocale(Locale(lang));
    }
  }

}