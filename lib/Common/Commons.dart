import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:generate_ai/View/In_App/Services_Page.dart';
import 'package:get/get.dart';

MediaQueryData mediaQueryData = MediaQuery.of(Get.context!);
double screenWidth = mediaQueryData.size.width;
double screenHeight = mediaQueryData.size.height;

Widget customTextField({
  required String hintText,
  Widget? suffixIcon,
  Widget? prefixIcon,
  required TextEditingController? controller,
  bool obscureText = false,
  TextInputType keyboardType = TextInputType.text,
  Function(String)? onChanged,
  double height = 45,
  double width = 380,
  int? maxLines = 1,
  double? borderWidth = 1,
  Color? boxColor = const Color(0x124F46E5),
}) {
  return Container(
    width: width,
    height: height,
    decoration: BoxDecoration(
      color: boxColor ?? const Color(0x124F46E5),
      borderRadius: BorderRadius.circular(8),
      border: Border.all(
        color: const Color(0x214F46E5),
        width: borderWidth ?? 1,
      ),
    ),
    child: TextField(
      controller: controller,
      obscureText: obscureText,
      keyboardType: keyboardType,
      onChanged: onChanged,
      maxLines: maxLines,

      // التعديل الجوهري هنا:
      // إذا كان maxLines يساوي null فهذا يعني أننا نريد توسعاً كاملاً (expands: true)
      // خلاف ذلك، يجب أن يكون expands: false لتجنب خطأ الـ TextField
      expands: maxLines == null,

      maxLength: 2000,
      textAlignVertical: maxLines == 1 ? TextAlignVertical.center : TextAlignVertical.top,
      textAlign: TextAlign.right,
      decoration: InputDecoration(
        hintText: hintText,
        hintStyle: const TextStyle(fontSize: 14, color: Colors.grey),

        // تعديل الـ Counter لكي لا يظهر رقم الـ maxLength إذا لم ترغبي في ذلك
        counterText: "",

        contentPadding: EdgeInsets.symmetric(
          horizontal: 12,
          vertical: maxLines == 1 ? 0 : 12,
        ),
        border: InputBorder.none,
        suffixIcon: suffixIcon != null
            ? IconTheme(
          data: const IconThemeData(color: Color(0xFF4039B8), size: 25),
          child: suffixIcon,
        )
            : null,
        prefixIcon: prefixIcon != null
            ? IconTheme(
          data: const IconThemeData(color: Color(0xFF4039B8), size: 25),
          child: prefixIcon,
        )
            : null,
      ),
    ),
  );
}

/////////////////////////////

Widget customGradientButton({
  required String title,
  required VoidCallback onPressed,
  double width = 340,
  double height = 55,
  Color? gradientColor1 = const Color(0xFF4F46E5),
  Color? gradientColor2 = const Color(0xFF9590EF),
}) {
  return Container(
    width: width,
    height: height,
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(25),
      gradient: LinearGradient(
        begin: Alignment.centerLeft,
        end: Alignment.centerRight,
        colors: [
          gradientColor1 ?? const Color(0xFF4F46E5),
          gradientColor2 ?? const Color(0xFF9590EF),
        ],
      ),
      boxShadow: [
        BoxShadow(
          color: const Color(0xFF9590EF).withOpacity(0.25),
          blurRadius: 20,
          spreadRadius: 2,
          // offset: const Offset(0, 4),
        ),
      ],
    ),
    child: ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.transparent,
        shadowColor: Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(25),
        ),
      ),
      child: Text(
        title,
        style: const TextStyle(
          fontFamily: 'AlJazeera',
          color: Colors.white,
          fontSize: 18,
          fontWeight: FontWeight.bold,
        ),
      ),
    ),
  );
}


//////////////////////////////////////////////////
// هذه الدالة عشان نعمل تحقق و تشيك بشكل تلقائي على الي بيدخله الكستومر
Widget buildValidationItem(String title, bool isValid , double fontSize) {
  return Padding(
    padding: const EdgeInsets.symmetric(vertical: 5),
    child: Row(
      children: [
        // استخدام الأيقونة مع تغيير اللون والحجم بناءً على الحالة
        AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeInOut,
          child: Icon(
            isValid ? CupertinoIcons.check_mark_circled_solid : CupertinoIcons.check_mark_circled, // تغيير شكل الأيقونة
            color: isValid ? Color(0xFF4F46E5) : Colors.grey.shade400, // تغيير اللون
            size: 22,
          ),
        ),
        const SizedBox(width: 5),
        Text(
          title,
          textDirection: TextDirection.rtl,
          style: TextStyle(
            fontSize: fontSize,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    ),
  );
}


/////////////////////////
Widget pageTheme(){
  return Stack(
    children: [
      Positioned(
        top: -40,
        left: -300,
        right: 0,
        child: Container(
          width: 250,
          height: 250,
          decoration: BoxDecoration(
            color: Colors.white,
            shape: BoxShape.circle,
            gradient: RadialGradient(
              // radius: 0.7,
              colors: [
                const Color(0xFF9590EF).withOpacity(0.10),
                Colors.transparent,
              ],
              stops:  const [0.0, 1.0],
            ),
            boxShadow: [
              BoxShadow(
                color:  const Color(0xFF9590EF).withOpacity(0.25),
                blurRadius: 250,
                spreadRadius: 10,
                offset: const Offset(0, 0),
              ),
            ],

          ),
        ),
      ),

      Positioned(
        // top: 750 ,
        // left:250 ,
        right: -50,
        bottom: -20,
        child: Container(
          width: 250,
          height: 250,
          decoration: BoxDecoration(
            color: Colors.white,
            shape: BoxShape.circle,
            gradient: RadialGradient(
              // radius: 0.7,
              colors: [
                const Color(0xFF9590EF).withOpacity(0.10),
                Colors.transparent,
              ],
              stops:  const [0.0, 1.0],
            ),
            boxShadow: [
              BoxShadow(
                color:  const Color(0xFF9590EF).withOpacity(0.25),
                blurRadius: 250,
                spreadRadius: 10,
                offset: const Offset(0, 0),
              ),
            ],

          ),
        ),
      ),
    ],
  );
}


////////////////////////////////////////////////
///////////////////////////////////////////////
// creating the home page items :
Widget homePageItems(
    String title,
    String content ,
    String imagePath,
    VoidCallback? onTap,
    {double? fontSize,}
    ){
  return InkWell(
    onTap: onTap,
    child: Container(
      height: 112,
      width: 262,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(5),
        color: Colors.white,
        border: Border.all(
          color: Colors.grey.withOpacity(0.3),
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.3),
            spreadRadius: 2,
            blurRadius: 2,
          ),
        ],
      ),
      child: Directionality(
        textDirection: TextDirection.rtl,
        child: Padding(
          padding: const EdgeInsets.all(5),
          child: Row(
            children: [
              Padding(
                padding: const EdgeInsets.only(bottom: 20),
                child: Image.asset(
                    imagePath,
                    height: 27,
                    width: 27,
                ),
              ),
              const SizedBox(width: 8,),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    textDirection: TextDirection.rtl,
                    softWrap: true,
                    overflow: TextOverflow.visible,
                    style: TextStyle(
                      fontFamily: 'AlJazeera',
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF4F46E5),
                    ),
                  ),
                  SizedBox(height: 5,),
                  Text(
                    content,
                    textDirection: TextDirection.rtl,
                    style: TextStyle(
                      fontFamily: 'AlJazeera',
                      fontSize: fontSize ?? 12,
                      fontWeight: FontWeight.bold,
                      color:Colors.black,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    ),
  );
}

///////////////////////////////////////////////////////////////////////
//////////////////////////////////////////////////////////////////////
void showCustomBottomSheet({
  required List<String> items,
  required List<VoidCallback> actions,
}) {
  // التأكد من أن عدد النصوص يساوي عدد الأوامر لتجنب الأخطاء
  if (items.length != actions.length) return;

  Get.bottomSheet(
    Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(30),
          topRight: Radius.circular(30),
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // المقبض الرمادي (ثابت)
          Container(
            width: 50,
            height: 5,
            margin: const EdgeInsets.only(bottom: 20),
            decoration: BoxDecoration(
              color: Colors.grey[300],
              borderRadius: BorderRadius.circular(10),
            ),
          ),

          // بناء القائمة ديناميكياً
          Flexible(
            child: ListView.separated(
              shrinkWrap: true, // مهم جداً ليأخذ حجم المحتوى فقط
              itemCount: items.length,
              separatorBuilder: (context, index) => const Divider(), // الفاصل ثابت
              itemBuilder: (context, index) {
                return ListTile(
                  title: Text(
                    items[index],
                    textAlign: TextAlign.right,
                    style: const TextStyle(
                      color: Color(0xFF5E5CE6),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  onTap: () {
                    Get.back();
                    actions[index]();
                  },
                );
              },
            ),
          ),
          const SizedBox(height: 20),
        ],
      ),
    ),
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
  );
}

//////////////////////////////////////////////////////////////////////////
/////////////////////////////////////////////////////////////////////////
////////////////////////////////////////////////////////////////////////
Widget toolsPagesHead(
    String header ,
    String subHeader ,
    ){
  return Column(
    crossAxisAlignment: CrossAxisAlignment.center,
    children: [
      const SizedBox(height: 40,),
       Directionality(
         textDirection: TextDirection.rtl,
         child: Text(
          header,
          textAlign: TextAlign.center,
          style: TextStyle(
            fontFamily: 'AlJazeera',
            fontSize: 27,
            fontWeight: FontWeight.bold,
            color: Color(0xFF4F46E5),
          ),
               ),
       ),
      const SizedBox(height: 10),
        Text(
        subHeader,
        textAlign: TextAlign.center,
        style: TextStyle(
          fontFamily: 'AlJazeera',
          fontSize: 15,
          fontWeight: FontWeight.bold,
          color: Colors.black87,
        ),
      ),
      const SizedBox(height: 25),
      // //////////////////////////
      Container(
        height: height*0.107,
        width: width*0.91,
        decoration: BoxDecoration(
          color: Colors.white70.withOpacity(.7),
          borderRadius: BorderRadius.circular(5),
          border: Border.all(
            color: Colors.grey.withOpacity(0),
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.3),
              spreadRadius: 2,
              blurRadius: 2,
            )
          ]
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15 , vertical: 15),
          child: Stack(
            children: [
              Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        children: [
                          Row(
                            children: [
                             const Icon(CupertinoIcons.bag, size: 20, color: Color(0xFF4F46E5),),
                              SizedBox(width: 5,),
                              const Text(
                                "رصيدك الحالي",
                                style: TextStyle(
                                  fontFamily: 'AlJazeera',
                                  fontSize: 13,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.black87,
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 5,),
                          const Text(
                            "14",
                            style: TextStyle(
                              fontFamily: 'AlJazeera',
                              fontSize: 17,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF4F46E5),
                            ),
                          ),
                        ],
                      ),
                      Column(
                        children: [
                          const Text(
                            "الباقة الحالية",
                            style: TextStyle(
                              fontFamily: 'AlJazeera',
                              fontSize: 11,
                              fontWeight: FontWeight.bold,
                              color: Colors.grey,
                            ),
                          ),
                          const Text(
                            "تجربة مجانية",
                            style: TextStyle(
                              fontFamily: 'AlJazeera',
                              fontSize: 11,
                              fontWeight: FontWeight.bold,
                              color: Colors.black87,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  ////////////////////////////
                  Container(
                    decoration: BoxDecoration(
                      color: CupertinoColors.systemGrey5,
                      borderRadius: BorderRadius.circular(2),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 10 , vertical: 3),
                      child: Row(
                        children: [
                          Icon(CupertinoIcons.calendar , color: Color(0xFF4F46E5), size: 15),
                          SizedBox(width: 5,),
                          const Text(
                            "6 أيام متبقية",
                            style: TextStyle(
                              fontFamily: 'AlJazeera',
                              fontSize: 11,
                              fontWeight: FontWeight.bold,
                              color: Colors.black87,
                            ),
                          ),
                        ],
                      ),
                    ),
                  )
                ],
              )
            ],
          ),
        ),
      ),
    ],
  );
}

///////////////////////////////////////////////////////////////////////////

// Widget toolsPagesContainer(
//     TextEditingController containerController,
//     String buttonTitle ,
//     String textFieldTitle ,
//     String hintText,
//     ){
//   return Center(
//     child: Container(
//       height: height*0.4,
//       width: width*0.91,
//       decoration: BoxDecoration(
//         color: Colors.white70.withOpacity(.7),
//         borderRadius: BorderRadius.circular(5),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.grey.withOpacity(0.3),
//             spreadRadius: 4,
//             blurRadius: 4,
//           )
//         ]
//       ),
//       child: Padding(
//         padding: const EdgeInsets.symmetric(horizontal: 15 , vertical: 20),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.center,
//           children: [
//             Align(
//               alignment: Alignment.centerRight,
//               child: Text(
//                 textFieldTitle,
//                 style: TextStyle(
//                   fontFamily: 'AlJazeera',
//                   fontSize: 14,
//                   fontWeight: FontWeight.bold,
//                   color: Color(0xFF4F46E5),
//                 ),
//               ),
//             ),
//             const SizedBox(height: 5,),
//             Stack(
//               children:[ customTextField(
//                   hintText: hintText,
//                   controller: containerController,
//                   height: height*0.18,
//                   borderWidth: 2,
//                   maxLines: null,
//                   boxColor: Colors.white60
//               ),
//                 Positioned(
//                   bottom: 0,
//                   right: 0,
//                   child: IconButton(
//                       onPressed: (){
//
//                       },
//                       icon: Icon(CupertinoIcons.mic, color: CupertinoColors.systemGrey, size: 22,)
//                   ),
//                 ),
//         ]),
//             Padding(
//               padding: const EdgeInsets.symmetric(vertical: 25 , horizontal: 8),
//               child: Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                 children: [
//                   contentContainerButtons(
//                       'images/ai_types/advanced.png', 'متقدم' , (){
//
//                   }
//                   ),
//                   contentContainerButtons(
//                       'images/ai_types/fast.png', 'سريع' , (){
//
//                   }
//                   ),
//                   contentContainerButtons(
//                       'images/ai_types/expert.png', 'خبير' , (){
//
//                   }
//                   ),
//                 ],
//               ),
//             ),
//
//             customGradientButton(
//               height: height*0.035,
//                 width: width*0.75,
//                 title: buttonTitle,
//                 onPressed: (){
//
//                 }
//             )
//           ],
//         ),
//       ),
//     ),
//   );
// }

Widget toolsPagesContainer({
  required TextEditingController containerController,
  required String buttonTitle,
  required String textFieldTitle,
  required String hintText,
  required RxBool isLoading,
  required RxDouble progressValue,
  required VoidCallback onGeneratePressed,
  required Widget resultContainer,
  bool showOptions = false, // القيمة الافتراضية أصبحت false
}) {
  return Center(
    child: Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        // --- 1. الكارد الرئيسي
        AnimatedSize(
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeInOut,
          child: Container(
            width: screenWidth * 0.91,
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(.9),
              borderRadius: BorderRadius.circular(15),
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withOpacity(0.2),
                  spreadRadius: 3,
                  blurRadius: 6,
                )
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisSize: MainAxisSize.min,
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 20),
                  child: Column(
                    children: [
                      Align(
                        alignment: Alignment.centerRight,
                        child: Text(
                          textFieldTitle,
                          textAlign: TextAlign.right,
                          style: const TextStyle(
                            fontFamily: 'AlJazeera',
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF4F46E5),
                          ),
                        ),
                      ),
                      const SizedBox(height: 8),

                      // حقل النص مع المايكروفون
                      Stack(
                        children: [
                          customTextField(
                              hintText: hintText,
                              controller: containerController,
                              height: screenHeight * 0.18,
                              borderWidth: 1.5,
                              maxLines: null,
                              boxColor: Colors.white
                          ),
                          Positioned(
                            bottom: 5,
                            right: 5,
                            child: IconButton(
                              onPressed: () {},
                              icon: const Icon(CupertinoIcons.mic, color: CupertinoColors.systemGrey, size: 22),
                            ),
                          ),
                        ],
                      ),

                      // الأزرار الاختيارية
                      if (showOptions) ...[
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 8),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              contentContainerButtons('images/ai_types/advanced.png', 'متقدم', () {}),
                              contentContainerButtons('images/ai_types/fast.png', 'سريع', () {}),
                              contentContainerButtons('images/ai_types/expert.png', 'خبير', () {}),
                            ],
                          ),
                        ),
                      ],

                      // الزر
                      Obx(() => customGradientButton(
                        height: screenHeight * 0.045,
                        width: screenWidth * 0.75,
                        title: isLoading.value ? "جاري التوليد..." : buttonTitle,
                        onPressed: isLoading.value ? () {} : onGeneratePressed,
                      )),
                    ],
                  ),
                ),

                // شريط الـ Progress
                Obx(() {
                  if (isLoading.value) {
                    int percentage = (progressValue.value * 100).toInt();
                    return Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 4),
                          child: Align(
                            alignment: Alignment.centerLeft,
                            child: Text(
                              "$percentage%",
                              style: const TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.bold,
                                color: Color(0xFF4F46E5),
                                fontFamily: "AlJazeera",
                              ),
                            ),
                          ),
                        ),
                        ClipRRect(
                          borderRadius: const BorderRadius.only(
                            bottomLeft: Radius.circular(15),
                            bottomRight: Radius.circular(15),
                          ),
                          child: LinearProgressIndicator(
                            value: progressValue.value,
                            backgroundColor: Colors.grey.shade100,
                            valueColor: const AlwaysStoppedAnimation<Color>(Color(0xFF4F46E5)),
                            minHeight: 6,
                          ),
                        ),
                      ],
                    );
                  }
                  return const SizedBox.shrink();
                }),
              ],
            ),
          ),
        ),

        // --- 2. كونتينر النتيجة السفلي
        resultContainer,
      ],
    ),
  );
}

///////////////////////////////////////////////////////////////
// 'images/ai_types/advanced.png'
Widget contentContainerButtons(
    String imagePath ,
    String title ,
    VoidCallback onTap
    ){
  return InkWell(
    onTap: onTap ,
    child: Container(
      height: height*0.065,
      width: width*0.2,
      decoration: BoxDecoration(
          color: Colors.white70,
          borderRadius: BorderRadius.circular(5),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.3),
              spreadRadius: 4,
              blurRadius: 4,
            )
          ]
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          ClipOval(
              child: Image.asset(imagePath)
          ),
           Text(
            title,
            style: TextStyle(
              fontFamily: 'AlJazeera',
              fontSize: 13,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),
        ],
      ),
    ),
  );
}

//////////////////////////////////////////////////////////////////
// Image Field
// الدالة الي باخد منها الصور
Widget imagePickerContainer({
  required Rxn<File> selectedImage,
  required VoidCallback onTap,
  double height = 200,
  double width = 410,
}) {
  return GestureDetector(
    onTap: onTap,
    child: Obx(() => Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: Colors.white60,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: const Color(0x404F46E5), style: BorderStyle.solid),
      ),
      child: selectedImage.value == null
          ? Padding(
            padding: const EdgeInsets.all(12.0),
            child: const Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
            Icon(CupertinoIcons.cloud_upload, size: 40, color: Colors.grey),
            SizedBox(height: 10),
            Text("اضغط لاختيار صورة", style: TextStyle(fontFamily: 'AlJazeera', color: Colors.grey)),
                    ],
                  ),
          )
          : ClipRRect(
        borderRadius: BorderRadius.circular(15),
        child: Image.file(selectedImage.value!, fit: BoxFit.cover),
      ),
    )),
  );
}

// الدالة الي رح تكون تسحب الصورة
Widget toolsPagesImageContainer({
  Widget? customChild,
  required String buttonTitle,
  required RxBool isLoading,
  required RxDouble progressValue,
  required VoidCallback onGeneratePressed,
  required Widget resultContainer,
}) {
  return Column(
    children: [
      customChild ?? const SizedBox(),
      const SizedBox(height: 25),

      Obx(() => isLoading.value
          ? Column(
        children: [
          // عرض النسبة المئوية فوق الشريط
          Align(
            alignment: Alignment.centerLeft,
            child: Text(
              "${(progressValue.value * 100).toInt()}%",
              textAlign: TextAlign.left,
              style: const TextStyle(
                fontFamily: 'AlJazeera',
                fontSize: 14,
                fontWeight: FontWeight.bold,
                color: Color(0xFF4F46E5),
              ),
            ),
          ),
          const SizedBox(height: 5),
          // شريط البروجرس بدون أي نصوص إضافية
          LinearProgressIndicator(
            value: progressValue.value,
            backgroundColor: Colors.grey.shade200,
            color: const Color(0xFF4F46E5),
          ),
        ],
      )
          : customGradientButton(
        title: buttonTitle,
        onPressed: onGeneratePressed,
      )),

      resultContainer,
    ],
  );
}

//////////////
Widget twoImagesPickerRow({
  required Rxn<File> image1,
  required Rxn<File> image2,
  required VoidCallback onTap1,
  required VoidCallback onTap2,
}) {
  return Row(
    mainAxisAlignment: MainAxisAlignment.center,
    children: [
      Expanded(child: imagePickerContainer(selectedImage: image1, onTap: onTap1, height: 130)),
      const Padding(
        padding: EdgeInsets.symmetric(horizontal: 10),
        child: Icon(CupertinoIcons.add, color: Colors.grey, size: 30),
      ),
      Expanded(child: imagePickerContainer(selectedImage: image2, onTap: onTap2, height: 130)),
    ],
  );
}
//////
Widget toolsPagesTwoImageContainer({
  Widget? customChild,
  TextEditingController? textController,
  required String buttonTitle,
  required RxBool isLoading,
  required RxDouble progressValue,
  required VoidCallback onGeneratePressed,
  String hint = "أضف أي تفاصيل إضافية لتحسين الأمر المولّد..." ,
}) {
  return Container(
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(15),
      border: Border.all(color: const Color(0x404F46E5), style: BorderStyle.solid),
    ),
    child: Padding(
      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 15),
      child: Column(
        children: [
          customChild ?? const SizedBox(),

          if (textController != null) ...[
            const SizedBox(height: 20),
            customTextField(
              hintText: hint,
              controller: textController,
              height: 100, // الطول المناسب للتصميم الذي أرفقتِه
              maxLines: null, // ليأخذ مساحة النص
            ),
          ],

          const SizedBox(height: 25),

          // الزر أو شريط البروجرس كآخر عنصر داخل الكونتينر
          Obx(() => isLoading.value
              ? Column(
            children: [
              Align(
                alignment: Alignment.centerLeft,
                child: Text("${(progressValue.value * 100).toInt()}%",
                    style: const TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF4F46E5))),
              ),
              const SizedBox(height: 5),
              LinearProgressIndicator(value: progressValue.value, color: const Color(0xFF4F46E5)),
            ],
          )
              : customGradientButton(title: buttonTitle, onPressed: onGeneratePressed)),
        ],
      ),
    ),
  );
}