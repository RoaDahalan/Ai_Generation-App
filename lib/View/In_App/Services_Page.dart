import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:generate_ai/Common/Commons.dart';
import 'package:generate_ai/Controller/In_App_Controllers/ServicesPage_Controller.dart';
import 'package:generate_ai/View/In_App/Navigation_Page.dart';
import 'package:get/get.dart';

/////////////
// اشغل التكست فيلد الموجود ,, و اشغل السريع و المتقد و غيره الي فيه
// و اخلي الاسم ييجي من المستخدم و الرصيد ييجي من حساب المستخدم
////////////
final ServicespageController controller = Get.find<ServicespageController>();
MediaQueryData mediaQuery = MediaQuery.of(Get.context!);
double height = mediaQuery.size.height;
double width = mediaQuery.size.width;


class ServicesPage extends StatelessWidget {
  const ServicesPage({super.key});

  @override
  Widget build(BuildContext context) {

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: ListView(
            scrollDirection: Axis.vertical,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  servicesPageHead(),
                  SizedBox(height: 30,),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 5),
                    child: Text(
                      // دمج الاسم المسترجع من الكنترولر مع النص الترحيبي
                      "أهلاً بك مجدداً، ${controller.nameController.text.isEmpty ? 'مستخدم' : controller.nameController.text}",
                      style: const TextStyle(
                        fontFamily: 'AlJazeera',
                        color: Color(0xFF4F46E5),
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    )
                  ),

                  SizedBox(height: 10,),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 5),
                    child: Text(
                      "كيف يمكننا مساعدتك لتوضيح افكارك؟!",
                      style: const TextStyle(
                        fontFamily: 'AlJazeera',
                        color: Colors.black87,
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),

                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    child: Column(
                      children: [
                        SizedBox(height: 20,),
                        pageButtons('نصي',),

                        SizedBox(height: 20,),
                        pageButtons('فيديو',),

                        SizedBox(height: 20,),
                        pageButtons('صور',),

                        SizedBox(height: 20,),
                        pageButtons('أدوات متقدمة',),
                      ],
                    ),
                  ),

                  SizedBox(
                    height: height*0.288,
                  ),
                  pageTextField(),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

////////////////////////////////////////////////////////////////////////////////
Widget servicesPageHead(){
  return Padding(
    padding: const EdgeInsets.only(left: 12 , right: 12 , top: 25 ,),
    child: Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                Container(
                  height: height*0.035,
                  width: width*0.27,
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8),
                      gradient: LinearGradient(
                          begin: Alignment.centerLeft,
                          end: Alignment.centerRight,
                          colors: [
                            Color(0xFF4F46E5).withOpacity(.85),
                            Color(0xFF201C5C).withOpacity(.85),
                          ]
                      )
                  ),
                  child: Padding(
                    padding: const EdgeInsets.symmetric( vertical: 5),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(CupertinoIcons.star_fill , size: 15, color: Colors.white,),
                        Text(
                          "الباقة المجانية",
                          style: const TextStyle(
                            fontFamily: 'AlJazeera',
                            color: Colors.white,
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                SizedBox(width: 10,),
                Container(
                  height: height*0.03,
                  width: width*0.18,
                  decoration: BoxDecoration(
                      color: Colors.grey[200],
                      borderRadius: BorderRadius.circular(5)
                  ),
                  child: Center(
                    child: Text(
                      "نشط",
                      style: const TextStyle(
                        fontFamily: 'AlJazeera',
                        color: Color(0xFF4F46E5),
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                )
              ],
            ),
            IconButton(
              onPressed: (){

              },
              icon: Icon(CupertinoIcons.ellipsis_vertical),
            )
          ],
        ),
        ///////////////////////////////////

        SizedBox(height: 20,),

        Row(
          children: [
            Icon(CupertinoIcons.bag , color: Color(0xFF4F46E5) , size: 20,),
            SizedBox(width: 2,),
            Text(
              "رصيدك الحالي",
              style: const TextStyle(
                fontFamily: 'AlJazeera',
                color: Color(0xFF4F46E5),
                fontSize: 15,
              ),
            ),
            SizedBox(width: 15,),
            Text(
              "40",
              style: const TextStyle(
                fontFamily: 'AlJazeera',
                color: Color(0xFF4F46E5),
                fontWeight: FontWeight.bold,
                fontSize: 20,
              ),
            ),
          ],
        ),
      ],
    ),
  );
}

///////////////////////////////////////
// Buttons in the page
Widget pageButtons(
    String title,
    ){
  return Container(
    height: height*0.035,
    width: width*0.3,
    decoration: BoxDecoration(
        color: Color(0xFF3F38B7).withOpacity(.22),
        borderRadius: BorderRadius.circular(5)
    ),
    child: Center(
      child: Text(
        title,
        style: const TextStyle(
          fontFamily: 'AlJazeera',
          color: Color(0xFF4F46E5),
          fontSize: 15,
          fontWeight: FontWeight.bold,
        ),
      ),
    ),
  );
}

///////////////////////////////////////////////////////////////////
// The page text field --> the main component in the page
Widget pageTextField(){
  return Center(
    child: Container(
      // height: height*0.13,
      width: width*0.9,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(
          color: Colors.grey.withOpacity(0.3),
          width: 1,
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
        padding: const EdgeInsets.symmetric(horizontal: 16 , vertical: 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Padding(
              padding: const EdgeInsets.only(bottom: 0 ,),
              child: TextField(
                // controller: controller,
                obscureText: false,
                keyboardType: TextInputType.text,
                textAlignVertical: TextAlignVertical.center,
                textAlign: TextAlign.right,
                maxLines: null,
                decoration: InputDecoration(
                  hint: Text(
                    "ما هي فكرتك...",
                    style: const TextStyle(
                      fontFamily: 'AlJazeera',
                      color: Colors.grey,
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                    ),
                  ),
                  border: InputBorder.none,
                )
              ),
            ),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    InkWell(
                      onTap: (){

                      },
                      child: Container(
                        height: 21,
                        width: 45,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(
                            color: Colors.grey,
                            width: 1,
                          )
                        ),
                        child: Icon(
                             CupertinoIcons.mic , size: 15, color: Color(0xFF4F46E5),),
                        ),
                      ),

                    SizedBox(width: 10,),

                    InkWell(
                      onTap: () {
                        // استدعاء الدالة المرنة التي صممناها سابقاً
                        showCustomBottomSheet(
                          items: ["سريع", "متقدم", "خبير"],
                          actions: [
                                () => controller.updateMode("سريع"),
                                () => controller.updateMode("متقدم"),
                                () => controller.updateMode("خبير"),
                          ],
                        );
                      },
                      child: Container(
                        height: 21,
                        width: 50,
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(color: Colors.grey, width: 1)
                        ),
                        child: Center(
                          child: Obx(() => Text(
                            controller.selectedMode.value, // سيظهر هنا المود المختار
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              fontFamily: 'AlJazeera',
                              color: Color(0xFF4F46E5),
                              fontSize: 9.5,
                              fontWeight: FontWeight.bold,
                            ),
                          )),
                        ),
                      ),
                    )
                  ],
                ),
                Row(
                  children: [
                    IconButton(
                        onPressed: (){
                          showCustomBottomSheet(
                              items: [
                                "ادوات النصوص",
                                "ادوات الصور",
                                "ادوات الفيديو",
                                "ادوات المنتجات"
                              ],
                              actions: [
                                    ()=>Get.to(NavigationPage()),
                                    ()=>Get.to(NavigationPage()),
                                    ()=>Get.to(NavigationPage()),
                                    ()=>Get.to(NavigationPage()),
                              ]
                          );
                        },
                        icon: Icon(
                          CupertinoIcons.slider_horizontal_3, size: 20,)
                    ),
                    IconButton(
                      onPressed: () {
                        // استخدام الدالة المرنة لعرض خيارات الاستيراد
                        showCustomBottomSheet(
                          items: ["استيراد صورة", "استيراد ملف"],
                          actions: [
                                () => controller.pickImage(), // استدعاء دالة الصور
                                () => controller.pickFiles(), // استدعاء دالة الملفات
                          ],
                        );
                      },
                      icon: const Icon(CupertinoIcons.plus, size: 20),
                    ),
                  ],
                ),
              ],
            )
          ],
        ),
      ),
    ),
  );
}