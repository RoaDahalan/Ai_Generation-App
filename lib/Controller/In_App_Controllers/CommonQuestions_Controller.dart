import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CommonquestionsController extends GetxController {
  final TextEditingController searchController = TextEditingController();
  var selectedCategory = "الكل".obs;
  var searchQuery = "".obs;

  // القائمة الأصلية الثابتة
  final List<Map<String, String>> _allFaqs = [
    {
      "category": "الميزات التقنية",
      "question": "ما هو كاشف نصوص الذكاء الاصطناعي؟",
      "answer": "كاشف نصوص الذكاء الاصطناعي هو أداة متقدمة تستخدم تقنيات تحليل متطورة للكشف عن النصوص المنشأة بواسطة نماذج الذكاء الاصطناعي."
    },
    {
      "category": "الميزات التقنية",
      "question": "لماذا تحتاج إلى كشف نصوص الذكاء الاصطناعي؟",
      "answer": "لضمان الشفافية والمصداقية في المحتوى الأكاديمي والمهني."
    },
    {
      "category": "الاشتراكات",
      "question": "كيف يمكنني إدارة اشتراكي؟",
      "answer": "يمكنك إدارة اشتراكك من خلال صفحة البروفايل تحت قسم إدارة الاشتراك."
    },
  ];

  // القائمة التي تظهر للمستخدم
  var displayedFaqs = <Map<String, String>>[].obs;

  @override
  void onInit() {
    super.onInit();
    displayedFaqs.assignAll(_allFaqs);
    // مراقبة تغير القسم لتحديث القائمة فوراً
    ever(selectedCategory, (_) => filterFaqs(searchController.text));
  }

  String normalizeArabic(String text) {
    return text
        .replaceAll('أ', 'ا')
        .replaceAll('إ', 'ا')
        .replaceAll('آ', 'ا')
        .replaceAll('ة', 'ه')
        .replaceAll('ى', 'ي');
  }

  void filterFaqs(String query) {
    searchQuery.value = query;
    String cleanQuery = normalizeArabic(query.trim().toLowerCase());

    var results = _allFaqs.where((faq) {
      String cleanQuestion = normalizeArabic(faq['question']!.toLowerCase());

      bool matchesSearch = cleanQuestion.contains(cleanQuery);
      bool matchesCategory = selectedCategory.value == "الكل" || faq['category'] == selectedCategory.value;

      return matchesSearch && matchesCategory;
    }).toList();

    displayedFaqs.assignAll(results);
  }
}