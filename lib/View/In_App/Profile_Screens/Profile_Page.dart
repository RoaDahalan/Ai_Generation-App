import 'dart:io';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:generate_ai/Controller/In_App_Controllers/Profile_Controller.dart';
import 'package:generate_ai/Controller/In_App_Controllers/SelectLanguage_Controller.dart';
import 'package:generate_ai/View/In_App/Profile_Screens/CommonQuestions_Page.dart';
import 'package:generate_ai/View/In_App/Profile_Screens/Select_Language.dart';
import 'package:generate_ai/View/In_App/Profile_Screens/Support.dart';
import 'package:get/get.dart';

// تقريبا الي ضايل : زر ارسال البريد + ربط ملف اللغة بصفحة اللغة
// + التأكد من تفعيل الإشعارات
//  و كمان البالانس ++ تشغيل شحن الرصيد و ادارة الاشتراك

final ProfileController controller = Get.find<ProfileController>();
final SelectlanguageController langController = Get.find<SelectlanguageController>();

// final userStorage = Get.find<UserStorageServices>();


final MediaQueryData mediaQueryData = MediaQuery.of(Get.context!);
double screenWidth = mediaQueryData.size.width;
double screenHeight = mediaQueryData.size.height;

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: Padding(
          padding: const EdgeInsets.all(12.0),
          child: ListView(
            scrollDirection: Axis.vertical,
            children: [
              Column(
                // crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SizedBox(height: 60,),

                  // Viewing and Editing Profile picture
                     Stack(
                       children:[
                         Obx(() => ClipOval(
                        child: Center(
                          child: Container(
                            height: 130,
                            width: 130,
                            decoration: BoxDecoration(
                              color: Colors.blueGrey[50],
                                borderRadius: BorderRadius.circular(90),
                              border: Border.all(
                                color: Colors.grey.withOpacity(.05),
                                width: 7,

                              )
                            ),
                            child: controller.imagePath.value.isEmpty
                                ? const Icon(CupertinoIcons.person, size: 50, color: Color(0xFF4F46E5)) // الحالة الافتراضية
                                : Image.file(
                              File(controller.imagePath.value),
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                        )),
                         /////
                         Positioned(
                           bottom: 0,
                           right: 155,
                           child: GestureDetector(
                             // Importanttttt
                             onTap: () => controller.pickProfileImage(), // استدعاء الدالة هنا
                             child: Container(
                               height: 35,
                               width: 35,
                               decoration: BoxDecoration(
                                 color: const Color(0xFF4F46E5).withOpacity(.8), // نفس لون تطبيقك الأساسي
                                 shape: BoxShape.circle,
                                 border: Border.all(color: Colors.white, width: 2), // إطار أبيض لتمييزها
                               ),
                               child: const Icon(
                                 CupertinoIcons.camera_fill,
                                 color: Colors.white,
                                 size: 18,
                               ),
                             ),
                           ),
                         ),
                       ]
                     ),

                  SizedBox(height: 20,),
                  Text(
                    // إذا كان الاسم فارغاً في الذاكرة سيعرض "مستخدم" كبديل مؤقت
                    "مرحباً، ${controller.nameController.text.isEmpty ? 'مستخدم' : controller.nameController.text}",
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontFamily: 'AlJazeera',
                      color: Color(0xFF4F46E5),
                      fontSize: 27,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  Text(
                    controller.emailController.text.isEmpty
                        ? "email@gmail.com"
                        : controller.emailController.text,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontFamily: 'AlJazeera',
                      color: Colors.black87,
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  SizedBox(height: 25,),
                  
                  pageContainer(
                      screenWidth*0.20,
                      screenHeight*0.8,
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 20 , vertical: 12),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Column(
                              children: [
                                Row(
                                  children: [
                                    Icon(CupertinoIcons.bag , color: Colors.white , size: 20,),
                                    SizedBox(width: 2,),
                                    Text(
                                      "رصيدك الحالي",
                                      style: const TextStyle(
                                        fontFamily: 'AlJazeera',
                                        color: Colors.white,
                                        fontWeight: FontWeight.bold,
                                        fontSize: 18,
                                      ),
                                    ),
                                  ],
                                ),
                                SizedBox(height: 5,),
                                Text(
                                  "1720",
                                  style: const TextStyle(
                                    fontFamily: 'AlJazeera',
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 18,
                                  ),
                                ),
                              ],
                            ),
                            /////////////////////////
                            InkWell(
                              onTap: (){},
                              child: Container(
                                height: screenHeight*0.03,
                                width: screenWidth*0.22,
                                decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.circular(20)
                                ),
                                child: Text(
                                  'شحن الرصيد',
                                  textAlign: TextAlign.center,
                                  style: const TextStyle(
                                    fontFamily: 'AlJazeera',
                                    color: Color(0xFF4F46E5),
                                    fontSize: 14,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                  ),
                  SizedBox(height: 15,),
                  pageContainer(
                      screenWidth*0.20,
                      screenHeight*0.8,
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 20 , vertical: 12),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                              child: Column(
                                children: [
                                  Row(
                                    children: [
                                      Text(
                                        "إدارة اشتراكك",
                                        style: const TextStyle(
                                          fontFamily: 'AlJazeera',
                                          color: Colors.white,
                                          fontWeight: FontWeight.bold,
                                          fontSize: 18,
                                        ),
                                      ),
                                    ],
                                  ),
                                  SizedBox(height: 5,),
                                  Expanded(
                                    child: Text(
                                      "أنت تستمتع حالياً بكافة مميزات نسخة المجانية لديك 5 ايام,متبقية في دورتك الحالية",
                                      softWrap: true,
                                      overflow: TextOverflow.visible,
                                      textAlign: TextAlign.start,
                                      style: const TextStyle(
                                        fontFamily: 'AlJazeera',
                                        color: Colors.white,
                                        fontWeight: FontWeight.bold,
                                        fontSize: 12,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            /////////////////////////
                            InkWell(
                              onTap: (){},
                              child: Container(
                                height: screenHeight*0.03,
                                width: screenWidth*0.22,
                                decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.circular(20)
                                ),
                                child: Text(
                                  "إدارة الاشتراك",
                                  textAlign: TextAlign.center,
                                  style: const TextStyle(
                                    fontFamily: 'AlJazeera',
                                    color: Color(0xFF4F46E5),
                                    fontSize: 14,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),),
                  SizedBox(height: 40,),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Column(
                      children: [
                        Row(
                          children: [
                            Icon(
                              CupertinoIcons.person_2,
                              color: Colors.black87,
                              size: 25,
                            ),
                            SizedBox(width: 10,),
                            Text(
                              "الدعم الفني",
                              textAlign: TextAlign.center,
                              style: const TextStyle(
                                fontFamily: 'AlJazeera',
                                color: Colors.black87,
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 15,),
                        profileItems(
                            CupertinoIcons.question,
                            'الاسئلة الشائعة',
                                (){
                              Get.to(()=>CommonquestionsPage());
                            }
                        ),
                        profileItems(
                            CupertinoIcons.mail,
                            'مراسلة الفريق عبر البريد الالكتروني',
                                (){
                                  Get.to(()=>Support());
                            }
                        ),
                        ////////////////////////////////////////////////////////
                        SizedBox(height: 15,),
                        Row(
                          children: [
                            Icon(
                              CupertinoIcons.settings,
                              color: Colors.black87,
                              size: 25,
                            ),
                            SizedBox(width: 10,),
                            Text(
                              "الإعدادات",
                              textAlign: TextAlign.center,
                              style: const TextStyle(
                                fontFamily: 'AlJazeera',
                                color: Colors.black87,
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 15,),


                            Padding(
                              padding: const EdgeInsets.only(bottom: 20),
                              child: Container(
                                height: screenWidth*0.17,
                                width: screenHeight*0.8,
                                decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.circular(10),
                                    boxShadow: [
                                      BoxShadow(
                                        color: Colors.grey.withOpacity(0.3),
                                        spreadRadius: 2,
                                        blurRadius: 2,
                                        offset: const Offset(0, 4),
                                      ),
                                    ]
                                ),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Padding(
                                      padding: const EdgeInsets.symmetric(horizontal: 15 , vertical: 10),
                                      child: Row(
                                        children: [
                                          Icon(
                                            CupertinoIcons.globe ,
                                            color: Color(0xFF4F46E5),
                                            size: 25,
                                          ),
                                          SizedBox(width: 10,),
                                          Text(
                                            "لغة التطبيق",
                                            textAlign: TextAlign.center,
                                            style: const TextStyle(
                                              fontFamily: 'AlJazeera',
                                              color: Colors.black87,
                                              fontSize: 16,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    //////
                                    Row(
                                      children: [
                                        // تغليف النص بـ Obx هو السر هنا
                                        Obx(() => Text(
                                          // عرض النص بناءً على الكود المختار في الكنترولر
                                          langController.selectedLanguage.value == 'ar' ? "العربية" : "English",
                                          textAlign: TextAlign.center,
                                          style: const TextStyle(
                                            fontFamily: 'AlJazeera',
                                            color: Color(0xFF4F46E5),
                                            fontSize: 14,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        )),
                                        Directionality(
                                          textDirection: TextDirection.ltr,
                                          child: IconButton(
                                            onPressed: () {
                                              // الانتقال لصفحة اختيار اللغة
                                              Get.to(() =>  SelectLanguage());
                                            },
                                            icon: const Icon(
                                              CupertinoIcons.back,
                                              color: Colors.grey,
                                              size: 30,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ),

                        Obx(() => profileItems(
                          CupertinoIcons.bell,
                          "تفضيلات الإشعارات",
                          (){
                            // controller.toggleNotifications()
                          },
                          trailing: CupertinoSwitch(
                            // اللون البنفسجي عند التفعيل
                            activeColor: const Color(0xFF4F46E5).withOpacity(0.7),
                            // اللون الرمادي عند التعطيل (تلقائي في Cupertino)
                            trackColor: Colors.grey[300],
                            value: controller.isNotificationsEnabled.value,
                            onChanged: (value) {
                              controller.toggleNotifications(value);
                            },
                          ),
                        )
                        ),


                        SizedBox(height: 15,),
                        Row(
                          children: [
                            Icon(
                              CupertinoIcons.bag,
                              color: Colors.black87,
                              size: 25,
                            ),
                            SizedBox(width: 10,),
                            Text(
                              "قانوني",
                              textAlign: TextAlign.center,
                              style: const TextStyle(
                                fontFamily: 'AlJazeera',
                                color: Colors.black87,
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 15,),
                        profileItems(
                          CupertinoIcons.lock_shield,
                          "سياسة الخصوصية",
                          (){},
                        ),
                        profileItems(
                          CupertinoIcons.doc_text,
                          "الشروط والاحكام",
                              (){},
                        ),


                        /////////////////
                        logoutButton(),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/////////////////////////////
// container method
Widget pageContainer(
    double height,
    double width,
    Widget child,
    ){
  return Container(
    height: height,
    width: width,
    decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        gradient: LinearGradient(
            begin: Alignment.centerLeft,
            end: Alignment.centerRight,
            colors: [
              Color(0xFF4F46E5).withOpacity(.85),
              Color(0xFF201C5C).withOpacity(.85),
            ]
        ),
      boxShadow: [
        BoxShadow(
          color: Colors.grey.withOpacity(0.3),
          spreadRadius: 2,
          blurRadius: 2,
          offset: const Offset(0, 4),
        ),
      ]
    ),
    child: child ,
  );
}



////////////////////////////////////////////
Widget profileItems(
    IconData icon,
    String text,
    VoidCallback? onPressed,
    {
      Widget? trailing,
    }) {
  return Padding(
    padding: const EdgeInsets.only(bottom: 20),
    child: Container(
      height: screenWidth * 0.17,
      width: screenHeight * 0.8,
      decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(10),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.3),
              spreadRadius: 2,
              blurRadius: 2,
              offset: const Offset(0, 4),
            ),
          ]),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
            child: Row(
              children: [
                Icon(icon, color: const Color(0xFF4F46E5), size: 25),
                const SizedBox(width: 10),
                Text(
                  text,
                  style: const TextStyle(
                    fontFamily: 'AlJazeera',
                    color: Colors.black87,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(left: 10),
            child: Directionality(
              textDirection: TextDirection.ltr,
              child: trailing ??
                  IconButton(
                    onPressed: onPressed,
                    icon: const Icon(CupertinoIcons.back, color: Colors.grey, size: 30),
                  ),
            ),
          ),
        ],
      ),
    ),
  );
}

/////////////////////////////////////////////
// LogOut button
Widget logoutButton(){
  return Padding(
    padding: const EdgeInsets.symmetric(horizontal: 12 , vertical: 10),
    child: InkWell(
      onTap: () {
        // إظهار مربع حوار للتأكيد (بما أنكِ مهتمة بـ HCI)
        Get.defaultDialog(
          title: "تسجيل الخروج",
          middleText: "هل أنتِ متأكدة من رغبتكِ في تسجيل الخروج؟",
          textConfirm: "تأكيد",
          textCancel: "إلغاء",
          confirmTextColor: Colors.white,
          buttonColor: Color(0xFF4F46E5),
          cancelTextColor: Colors.grey,
          onConfirm: () => controller.logout(),
        );
      },
      child: Container(
          height: screenWidth * 0.13,
          width: screenHeight * 0.7,
        decoration: BoxDecoration(
          color: Colors.red.withOpacity(0.08),
          borderRadius: BorderRadius.circular(10),
          boxShadow: [
            BoxShadow(
              color: Colors.white.withOpacity(0.3),
              spreadRadius: 2,
              blurRadius: 2,
              offset: const Offset(0, 4),
            )
          ]
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "تسجيل خروج",
              style: const TextStyle(
                fontFamily: 'AlJazeera',
                color: Colors.red,
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(width: 10,),
            Icon(CupertinoIcons.square_arrow_left , color: Colors.red , size: 25,),

          ],
        ),
      ),
    ),
  );
}