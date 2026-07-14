import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:generate_ai/Common/Commons.dart';
import 'package:generate_ai/Controller/In_App_Controllers/SelectLanguage_Controller.dart';
import 'package:get/get.dart';
class SelectLanguage extends StatelessWidget {
  const SelectLanguage({super.key});

  @override
  Widget build(BuildContext context) {
    final SelectlanguageController controller = Get.find<SelectlanguageController>();

    return Directionality(
      textDirection: TextDirection.ltr,
      child: Scaffold(
        backgroundColor: Colors.white,
        body: Stack(
          children: [
            pageTheme(), // الثيم الخاص بكِ (الخلفية المتدرجة)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const SizedBox(height: 60),
                  Align(
                    alignment: Alignment.topRight,
                    child: Directionality(
                      textDirection: TextDirection.rtl,
                      child: IconButton(
                        onPressed: () => Get.back(),
                        icon: const Icon(CupertinoIcons.back, size: 25, color: Colors.grey),
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  const Text(
                    "اختيار اللغة",
                    style: TextStyle(
                      fontFamily: 'AlJazeera',
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF4F46E5),
                    ),
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    "خصص تجربة استخدامك باختيار لغتك المفضلة",
                    textAlign: TextAlign.center,
                    style: TextStyle(fontFamily: 'AlJazeera', fontSize: 14, color: Colors.black),
                  ),
                  const SizedBox(height: 40),

                  // خيارات اللغة
                  Obx(() => Column(
                    children: [
                      _buildLanguageCard(
                        title: "لغة الجهاز",
                        subtitle: "Same as device",
                        langCode: "sys",
                        icon: CupertinoIcons.settings,
                        isSelected: controller.selectedLanguage.value == 'sys',
                        onTap: () => controller.changeLanguage('sys'),
                      ),
                      const SizedBox(height: 15),
                      _buildLanguageCard(
                        title: "العربية",
                        subtitle: "Arabic",
                        langCode: "ar",
                        iconText: "ع",
                        isSelected: controller.selectedLanguage.value == 'ar',
                        onTap: () => controller.changeLanguage('ar'),
                      ),
                      const SizedBox(height: 15),
                      _buildLanguageCard(
                        title: "English",
                        subtitle: "UK / US",
                        langCode: "en",
                        iconText: "En",
                        isSelected: controller.selectedLanguage.value == 'en',
                        onTap: () => controller.changeLanguage('en'),
                      ),
                    ],
                  )),

                  SizedBox(height: 40,),
                  const Text(
                    "سيتم تغيير لغة التطبيق فوراً",
                    style: TextStyle(fontFamily: 'AlJazeera',
                        fontSize: 15,
                        color: Color(0xFF4F46E5), fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 50),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLanguageCard({
    required String title,
    required String subtitle,
    required String langCode,
    required VoidCallback onTap,
    required bool isSelected,
    IconData? icon,
    String? iconText,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        padding: const EdgeInsets.all(15),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFFEEF2FF) : Colors.white,
          borderRadius: BorderRadius.circular(15),
          border: Border.all(
            color: isSelected ? const Color(0xFF4F46E5) : Colors.grey.shade200,
            width: isSelected ? 2 : 1,
          ),
          boxShadow: [
            BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 10, offset: const Offset(0, 5))
          ],
        ),
        child: Row(
          children: [
            if (isSelected)
              const Icon(CupertinoIcons.check_mark_circled, color: Color(0xFF4F46E5)),
            const Spacer(),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                Text(subtitle, style: const TextStyle(color: Colors.grey, fontSize: 12)),
              ],
            ),
            const SizedBox(width: 15),
            // أيقونة اللغة أو الحرف
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(color: Colors.grey.shade50, shape: BoxShape.circle),
              child: icon != null
                  ? Icon(icon, size: 20, color: const Color(0xFF4F46E5))
                  : Text(iconText!, style: const TextStyle(color: Color(0xFF4F46E5), fontWeight: FontWeight.bold)),
            ),
          ],
        ),
      ),
    );
  }

}
