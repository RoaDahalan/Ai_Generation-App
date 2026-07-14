import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:generate_ai/Common/Commons.dart';
import 'package:generate_ai/Controller/In_App_Controllers/NavigationPage_Controller.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
class NavigationPage extends StatelessWidget {
   NavigationPage({super.key});

  final NavigationController controller= Get.put(NavigationController());


  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: Colors.white,
        body: Stack(
          children: [
            pageTheme(),

            Positioned.fill(
              child: Obx(() => IndexedStack(
                index: controller.currentIndex.value,
                children: controller.pages,
              )
              ),
            ),
          ],
        ),
        
        bottomNavigationBar: Obx(() => BottomNavigationBar(
          currentIndex: controller.currentIndex.value,
          onTap: controller.changePage,

          // التنسيق الجمالي
          type: BottomNavigationBarType.fixed,
          selectedItemColor: Color(0xFF4F46E5),
          unselectedItemColor: Colors.grey,
          selectedLabelStyle: const TextStyle(fontWeight: FontWeight.bold),
          showUnselectedLabels: true,

          items:  [
            BottomNavigationBarItem(
              icon: Icon(CupertinoIcons.home),
              label: 'الرئيسية',
            ),
            BottomNavigationBarItem(
              icon: Icon(CupertinoIcons.square_grid_2x2_fill),
              label: 'الخدمات',
            ),
            BottomNavigationBarItem(
              icon: Icon(CupertinoIcons.briefcase),
              label: 'الباقات',
            ),
            BottomNavigationBarItem(
              icon: Icon(CupertinoIcons.person),
              label: 'البروفايل',
            ),
          ],
        ),
        ),
      ),
    );
  }
}
