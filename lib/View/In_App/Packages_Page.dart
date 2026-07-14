import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:generate_ai/Common/Commons.dart';
import 'package:generate_ai/Controller/In_App_Controllers/Packages_Controller.dart';
import 'package:generate_ai/View/In_App/Services_Page.dart';
import 'package:get/get.dart';

final PackagesController controller = Get.find<PackagesController>();

MediaQueryData mediaQueryData = MediaQuery.of(Get.context!);
double screenWidth = mediaQueryData.size.width;
double screenHeight = mediaQueryData.size.height;


class PackagesPage extends StatelessWidget {
  const PackagesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Container(
        child: Column(
          children: [
            const SizedBox(height: 100),
            const Text("خطط الأسعار", style: TextStyle(fontFamily: 'AlJazeera', fontSize: 20, color: Colors.black , fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            const Text("استثمر في إبداعك اليوم",
                style: TextStyle(fontFamily: 'AlJazeera', fontSize: 30, fontWeight: FontWeight.bold, color: Color(0xFF4F46E5))),
            SizedBox(height: 20,),
            const Text("باقات مرنة مصممة خصيصاً لتناسب احتياجاتك، من الهواة إلى المحترفين .", style: TextStyle(fontFamily: 'AlJazeera', fontSize: 13, color: Colors.black , fontWeight: FontWeight.bold)),

            // منطقة عرض الباقات (التمرير العرضي)
            Expanded(
              child: PageView.builder(
                controller: controller.pageController,
                itemCount: controller.packagesData.length,
                itemBuilder: (context, index) {
                  var item = controller.packagesData[index];
                  return buildPackageCard(
                    image: item['image'],
                    title: item['title'],
                    description: item['description'],
                    price: item['price'],
                    features: (item['features'] as List).cast<String>(),
                    buttonColor: item['color'],
                    buttonText: item['buttonText'],
                    hasGradientBorder: item['isGradient'] ?? false,
                  );
                },
              ),
            ),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }
}

Widget buildPackageCard({
  String image = "",
  required String title,
  String? price = "",
  String description = "",
  required List<String> features,
  required Color buttonColor,
  bool hasGradientBorder = false,
  String buttonText = "اشترك الآن",
  VoidCallback? onPressed,
}) {
  return Container(
    margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 20),
    padding: const EdgeInsets.all(3),
    decoration: BoxDecoration(
      boxShadow: [
        BoxShadow(
          color: Colors.grey.withOpacity(0.3),
          spreadRadius: 2,
          blurRadius: 5,
        )
      ],
      borderRadius: BorderRadius.circular(25),
      gradient: hasGradientBorder
          ? const LinearGradient(colors: [Colors.blue, Colors.purple, Colors.pink])
          : const LinearGradient(colors: [Colors.grey, Colors.black12, Colors.white70]),
    ),
    child: Container(
      decoration: BoxDecoration(
        gradient: hasGradientBorder
            ? LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            const Color(0xFFFFD5E7), // لوفندر خفيف جداً
            const Color(0xFFD4D2FF), // أرجواني فاتح
            // Colors.white,
          ],
        )
            : null,
        color: hasGradientBorder ? null : Colors.white,
        borderRadius: BorderRadius.circular(25),
      ),
      child: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 15 , vertical: 30),
        shrinkWrap: true,
        physics: const BouncingScrollPhysics(),
        children: [
          // 1. الصورة بتنسيق أصغر لتقليل المسافات
          if (image.isNotEmpty)
            Image.asset(image, height: height * 0.13, fit: BoxFit.contain),

          const SizedBox(height: 10),

          // 2. العنوان
          Text(
              title,
              textAlign: TextAlign.center,
              style: const TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF4F46E5),
                  fontFamily: "AlJazeera"
              )
          ),

          const SizedBox(height: 5),
          Text(
              description,
              textAlign: TextAlign.center,
              style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                  fontFamily: "AlJazeera"
              )
          ),
          SizedBox(height: 5,),
          // 3. السعر
          Center(
            child: Text(
              price.toString(),
              style: TextStyle(fontSize: 18, color: buttonColor, fontWeight: FontWeight.bold),
            ),
          ),

          // 4. قائمة المزايا (بدون ListView.builder لتجنب تباعد المسافات)
          ...features.map((feature) => Padding(
            padding: const EdgeInsets.symmetric(vertical: 4), // مسافة صغيرة بين المزايا
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Icon(CupertinoIcons.check_mark, color: Colors.green, size: 18),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    feature,
                    style: const TextStyle(fontSize: 14, color: Colors.black87, fontFamily: "AlJazeera"),
                  ),
                ),
              ],
            ),
          )).toList(),

          const SizedBox(height: 25),

          // 5. الزر في النهاية تماماً
          Center(
            child: customGradientButton(
                title: '$buttonText',
                onPressed: onPressed ?? () {},
                height: height * 0.05,
                width: width * 0.55
            ),
          ),
        ],
      ),
    ),
  );
}