import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:generate_ai/main.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

class ServicespageController extends GetxController {

  TextEditingController nameController = TextEditingController();
  @override
  void onInit() {
    // TODO: implement onInit
    super.onInit();
    nameController.text = prefs?.getString('user_name') ?? "";
  }

  //////////////////////////////////////////
  var selectedMode = "سريع".obs;

  void updateMode(String newMode) {
    selectedMode.value = newMode;
  }

/////////////////////////////////
  // دالة لاختيار الصور
  Future<void> pickImage() async {
    final ImagePicker picker = ImagePicker();
    final XFile? image = await picker.pickImage(source: ImageSource.gallery);
    if (image != null) {
      print("تم اختيار الصورة: ${image.path}");
      // هنا يمكنكِ رفع الصورة للسيرفر أو عرضها
    }
  }

  // دالة لاختيار الملفات (PDF, Doc, etc.)
  Future<void> pickFiles() async {
    try {
      // التعديل الأساسي: إضافة .platform للوصول للدالة
      FilePickerResult? result = await FilePicker.pickFiles(
        type: FileType.custom,
        allowedExtensions: ['pdf', 'doc', 'docx', 'txt'], // تحديد أنواع الملفات
      );

      if (result != null) {
        // الحصول على مسار الملف المختار
        String? filePath = result.files.single.path;
        print("تم اختيار ملف: $filePath");

        // هنا يمكنكِ إضافة المنطق الخاص بمعالجة الملف في تطبيقك
      } else {
        // في حال قام المستخدم بإغلاق النافذة دون اختيار ملف
        print("تم إلغاء عملية اختيار الملف");
      }
    } catch (e) {
      // معالجة أي خطأ قد يحدث أثناء الوصول لذاكرة الجهاز
      print("حدث خطأ أثناء اختيار الملف: $e");
    }
  }

}