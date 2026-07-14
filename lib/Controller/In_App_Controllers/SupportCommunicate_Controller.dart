import 'package:flutter/cupertino.dart';
import 'package:generate_ai/main.dart';
import 'package:get/get.dart';

class Supportontroller extends GetxController {

  @override
  void onInit() {
    super.onInit();
  }

  TextEditingController emailController = TextEditingController();
  TextEditingController choicesController = TextEditingController();
  TextEditingController topicController = TextEditingController();

  var selectedIssue = Rxn<String>();
  List<String> issuesList = ["مشكلة تقنية", "استفسار عن اشتراك", "اقتراح جديد"];

  // void sendEmail() async {
  //   final String recipientEmail = 'support@yourapp.com'; // بريد الدعم الخاص بك
  //   final String subject = 'دعم التطبيق: ${selectedIssue.value ?? "بدون عنوان"}';
  //   final String body = 'من: ${emailController.text}\n\nالرسالة:\n${topicController.text}';
  //
  //   final Uri emailLaunchUri = Uri(
  //     scheme: 'mailto',
  //     path: recipientEmail,
  //     query: encodeQueryParameters(<String, String>{
  //       'subject': subject,
  //       'body': body,
  //     }),
  //   );
  //
  //   if (await canLaunchUrl(emailLaunchUri)) {
  //     await launchUrl(emailLaunchUri);
  //   } else {
  //     Get.snackbar("خطأ", "لا يمكن فتح تطبيق البريد حالياً");
  //   }
  // }
  //
  // // دالة مساعدة لتشفير الروابط بشكل صحيح
  // String? encodeQueryParameters(Map<String, String> params) {
  //   return params.entries
  //       .map((MapEntry<String, String> e) =>
  //   '${Uri.encodeComponent(e.key)}=${Uri.encodeComponent(e.value)}')
  //       .join('&');
  // }


}