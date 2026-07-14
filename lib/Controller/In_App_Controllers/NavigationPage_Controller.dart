import 'package:flutter/material.dart';
import 'package:generate_ai/View/In_App/Home_Page.dart';
import 'package:generate_ai/View/In_App/Packages_Page.dart';
import 'package:generate_ai/View/In_App/Profile_Screens/Profile_Page.dart';
import 'package:generate_ai/View/In_App/Services_Page.dart';
import 'package:get/get.dart';

class NavigationController extends GetxController {
  // متغير لمتابعة رقم الصفحة الحالية
  var currentIndex = 0.obs;

  final List<Widget> pages = [
    Center(child: HomePage()),
    Center(child: ServicesPage(),),
    Center(child: PackagesPage(),),
    Center(child: ProfilePage(),),
  ];

  // دالة لتغيير الصفحة
  void changePage(int index) {
    currentIndex.value = index;
  }
}