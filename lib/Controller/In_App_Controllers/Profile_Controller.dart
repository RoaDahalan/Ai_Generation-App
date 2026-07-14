import 'package:flutter/material.dart';
import 'package:generate_ai/Services/User_Storage_Services.dart';
import 'package:generate_ai/View/LoginScreen.dart';
import 'package:generate_ai/main.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ProfileController extends GetxController {

  TextEditingController emailController = TextEditingController();
  TextEditingController nameController = TextEditingController();

  final userStorage = Get.find<UserStorageServices>();


  @override
  void onInit() {
    super.onInit();

    emailController.text = userStorage.userEmail.value ?? "";
    nameController.text = userStorage.userName.value ?? "";

    // emailController.text = prefs?.getString('user_email') ?? "";
    // nameController.text = prefs?.getString('user_name') ?? "";

    loadNotificationPreference(); // تحميل التفضيلات فور تشغيل الكنترولر

  }

  var imagePath = "".obs;

  final ImagePicker _picker = ImagePicker();

  // دالة لاختيار صورة من المعرض وتحديثها
  Future<void> pickProfileImage() async {
    final XFile? image = await _picker.pickImage(source: ImageSource.gallery);
    if (image != null) {
      imagePath.value = image.path; // تحديث المسار فوراً
    }
  }

  /////////////////////////////////////////
//////////////////////////////////////////

  // متغير مراقب لحالة الإشعارات
  var isNotificationsEnabled = true.obs;

// 1. دالة لتحميل الحالة من الذاكرة
  void loadNotificationPreference() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    // إذا لم يجد قيمة سيعتبرها true افتراضياً
    isNotificationsEnabled.value = prefs.getBool('notifications_enabled') ?? true;
  }

  // 2. دالة تبديل الحالة وحفظها
  void toggleNotifications(bool value) async {
    isNotificationsEnabled.value = value;

    // حفظ القيمة في الذاكرة الدائمة
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setBool('notifications_enabled', value);

    // هنا يمكنكِ مستقبلاً استدعاء دالة من Firebase Messaging
    // لإيقاف استلام الإشعارات فعلياً (Subscribe/Unsubscribe)
    if (value) {
      print("تم تفعيل الإشعارات");
    } else {
      print("تم تعطيل الإشعارات");
    }
  }

  ///////////////////////////
/////////////////////////////
  void logout() async {
    await supabase.auth.signOut(); // تسجيل الخروج من سوبابيس
    await prefs?.clear(); // مسح كل البيانات المحفوظة (الإيميل، الاسم، اللغة، الإشعارات)
    Get.offAllNamed('/login'); // العودة لصفحة تسجيل الدخول
  }
}

