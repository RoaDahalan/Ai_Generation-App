import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:generate_ai/Common/Commons.dart';
import 'package:generate_ai/Services/User_Storage_Services.dart';
import 'package:generate_ai/View/Ai_Tools/Image_Tools/Image_Prompt_Generation.dart';
import 'package:generate_ai/View/Ai_Tools/Image_Tools/Image_To_Prompt.dart';
import 'package:generate_ai/View/Ai_Tools/Image_Tools/Image_To_Text.dart';
import 'package:generate_ai/View/Ai_Tools/Image_Tools/NanoBanana_Prompt_Generator.dart';
import 'package:generate_ai/View/Ai_Tools/Image_Tools/Two_Images_To_Prompt.dart';
import 'package:generate_ai/View/Ai_Tools/Product_Tools/ProductCatalog_Maker.dart';
import 'package:generate_ai/View/Ai_Tools/Text_Tools/Ai_Humanizer.dart';
import 'package:generate_ai/View/Ai_Tools/Text_Tools/Ai_Text_Detector.dart';
import 'package:generate_ai/View/Ai_Tools/Text_Tools/Prompt_Generation.dart';
import 'package:generate_ai/View/Ai_Tools/Text_Tools/Prompt_Checking.dart';
import 'package:generate_ai/View/Ai_Tools/Video_Tools/Advanced_Video_Prompt.dart';
import 'package:generate_ai/View/Ai_Tools/Video_Tools/Video_Prompt_Generation.dart';
import 'package:get/get.dart';

// IMP  عشان نجيب معلومات المستخدم من السوبا //// هي مربوطة فعليا في المين موجودة كمالتها جوا دالة المين و السيرفسز
final userStorage = Get.find<UserStorageServices>();
// final fullName = userStorage.userName.value;
// String firstName = fullName.trim().split(' ').first;

class HomePage extends StatelessWidget {
  const HomePage({super.key});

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
            children:[
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.only(left: 12 , right: 12 , top: 25 ,),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          Container(
                            height: 36,
                            width: 115,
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
                            height: 30,
                            width: 50,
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
                            //////////////////////////////////////////////////
                            //////////////////////////////////////////////////
                            //////////////////////////////////////////////////
                            // Get.to(()=>Loginscreen());
                          },
                          icon: Icon(CupertinoIcons.ellipsis_vertical),
                      )
                    ],
                  ),
                ),

                SizedBox(height: 25,),
                Container(
                  height: 100,
                  width: 410,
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
                  child: Expanded(
                    child: Padding(
                      padding: const EdgeInsets.symmetric( vertical: 5),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 15 , vertical: 7),
                            child: Column(
                              children: [
                                Obx(() => Text(
                                  userStorage.userName.value.isNotEmpty
                                      ? "أهلاً بك مجدداً، ${userStorage.userName.trim().split(' ').first}"
                                      : "أهلاً بك مجدداً...", // تظهر ريثما يتم جلب الاسم
                                  style: const TextStyle(
                                    fontFamily: 'AlJazeera',
                                    color: Colors.white,
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                ),
                                SizedBox(height: 10,),
                                Text(
                                  "عضو منذ٢٢ أبريل ٢٠٢٦ً",
                                  style: const TextStyle(
                                    fontFamily: 'AlJazeera',
                                    color: Colors.white,
                                    fontSize: 14,
                                  ),
                                ),
                                SizedBox(height: 2,),
                                Text(
                                  "حتى٢٩ أبريل ٢٠٢٦",
                                  style: const TextStyle(
                                    fontFamily: 'AlJazeera',
                                    color: Colors.white,
                                    fontSize: 11,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          ////
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 35 , vertical: 15),
                            child: Column(
                              children: [
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Icon(CupertinoIcons.bag , color: Colors.white , size: 20,),
                                    SizedBox(width: 2,),
                                    Text(
                                      "رصيدك الحالي",
                                      style: const TextStyle(
                                        fontFamily: 'AlJazeera',
                                        color: Colors.white,
                                        fontSize: 15,
                                      ),
                                    ),
                                  ],
                                ),
                                SizedBox(height: 5,),
                                Text(
                                  "40",
                                  style: const TextStyle(
                                    fontFamily: 'AlJazeera',
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 20,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),



                SizedBox(height: 30,),
                Text(
                  "ادوات النصوص",
                  textDirection: TextDirection.rtl,
                  style: const TextStyle(
                    fontFamily: 'AlJazeera',
                    color: Color(0xFF4F46E5),
                    fontWeight: FontWeight.bold,
                    fontSize: 20,
                  ),
                ),
                SizedBox(height: 5,),
                SizedBox(
                  height: 82,
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    padding: EdgeInsets.all(3),
                    children: [
                      homePageItems(
                          'توليد الأوامر',
                          'حوّل أفكارك إلى أوامر احترافية',
                        'images/home_images/image1.png',
                          (){
                            Get.to(()=>PromptGeneration());
                          },
                      ),
                      SizedBox(width: 10,),
                      homePageItems(
                          'فحص النصوص',
                          'تحقق من جودة أوامرك',
                          'images/home_images/image2.png',
                              (){
                            Get.to(()=> PromptChecking());
                          }
                      ),
                      SizedBox(width: 10,),
                      homePageItems(
                          'كاشف النصوص',
                          'اكتشف مصدر النصوص',
                          'images/home_images/image2.png',
                              (){
                            Get.to(()=> AiTextDetector());
                          }
                      ),
                      SizedBox(width: 10,),
                      homePageItems(
                          'إعادة الصياغة',
                          "حوّل النصوص إلى أسلوب بشري",
                          'images/home_images/image2.png',
                              (){
                            Get.to(()=> AiHumanizer());
                          }
                      ),
                    ],
                  ),
                ),
                ///////////////////////////
                SizedBox(height: 20,),
                Text(
                  "ادوات الصور",
                  textDirection: TextDirection.rtl,
                  style: const TextStyle(
                    fontFamily: 'AlJazeera',
                    color: Color(0xFF4F46E5),
                    fontWeight: FontWeight.bold,
                    fontSize: 20,
                  ),
                ),
                SizedBox(height: 5,),
                SizedBox(
                  height: 82,
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    padding: EdgeInsets.all(3),
                    children: [
                      homePageItems(
                          'توليد أوامر الصور',
                          'أنشئ صوراً مذهلة بالذكاء الاصطناعي',
                        'images/home_images/image3.png',
                              (){
                                Get.to(()=> ImagePromptGeneration());
                          },
                      ),
                      SizedBox(width: 10,),
                      homePageItems(
                          'مُوَلِّد أوامر نانو بنانا',
                          'أنشئ أوامر احترافية باستخدام تقنية نانو بنانا',
                        'images/home_images/image4.png',
                              (){
                                Get.to(()=> NanobananaPromptGenerator());
                          },
                          fontSize: 10,
                      ),
                      SizedBox(width: 10,),
                      homePageItems(
                        'محول الصور إلى أوامر',
                        'حول صورك إلى أوامر احترافية',
                        'images/home_images/image3.png',
                            (){
                          Get.to(()=> ImageToPrompt());
                        },
                      ),
                      //////////////////////////
                      SizedBox(width: 10,),
                      homePageItems(
                        "دمج صورتين في أمر",
                        "ادمج صورتين في أمر واحد",
                        'images/home_images/image3.png',
                            (){
                          Get.to(()=> TwoImagesToPrompt());
                        },
                      ),
                      SizedBox(width: 10,),
                      homePageItems(
                        "تحويل الصورة إلى نص",
                        "استخراج النصوص من الصور",
                        'images/home_images/image3.png',
                            (){
                          Get.to(()=> ImageToText());
                        },
                      ),
                    ],
                  ),
                ),
                ///////////////////////////////'
                SizedBox(height: 20,),
                Text(
                  "ادوات الفيديو",
                  textDirection: TextDirection.rtl,
                  style: const TextStyle(
                    fontFamily: 'AlJazeera',
                    color: Color(0xFF4F46E5),
                    fontWeight: FontWeight.bold,
                    fontSize: 20,
                  ),
                ),
                SizedBox(height: 5,),
                SizedBox(
                  height: 82,
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    padding: EdgeInsets.all(3),
                    children: [
                      homePageItems(
                          'توليد أوامر الفيديو - VEO3',
                          'أنشئ مقاطع فيديو مذهلة',
                          'images/home_images/image5.png',
                              (){
                                Get.to(()=> VideoPromptGeneration());
                          }
                      ),
                      SizedBox(width: 10,),
                      homePageItems(
                          'لوحة أوامر الفيديو المتقدمة',
                          'قم بإنشاء مشاهد كاملة لفكرتك',
                          'images/home_images/image6.png',
                              (){
                                Get.to(()=>AdvancedVideoPrompt());
                          }
                      ),
                    ],
                  ),
                ),
                ////////////////////////////
                SizedBox(height: 20,),
                Text(
                  "ادوات المنتجات",
                  textDirection: TextDirection.rtl,
                  style: const TextStyle(
                    fontFamily: 'AlJazeera',
                    color: Color(0xFF4F46E5),
                    fontWeight: FontWeight.bold,
                    fontSize: 20,
                  ),
                ),
                SizedBox(height: 5,),
                SizedBox(
                  height: 82,
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    padding: EdgeInsets.all(3),
                    children: [
                      homePageItems(
                          'صانع كتالوج المنتجات',
                          'أنشئ وصف احترافي لمنتجاتك',
                          'images/home_images/image7.png',
                          // 'images/home_images/image7.png'
                              (){
                                Get.to(()=>ProductcatalogMaker());
                          }
                      ),
                    ],
                  ),
                ),

                ///////////////////////////////
                //////////////////////////////

                SizedBox(height: 20,),
                Center(
                  child: Container(
                    height: 300,
                    width: 415,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(5),
                      color: Colors.white,
                      border: Border.all(
                        color: Colors.grey.withOpacity(0.3),
                        width: 2,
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
                      padding: const EdgeInsets.all(8.0),
                      child: ListView(
                        scrollDirection: Axis.vertical,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Row(
                                children: [
                                  IconButton(
                                      onPressed: (){

                                      },
                                      icon: Icon(CupertinoIcons.arrow_counterclockwise,
                                        color: Color(0xFF4F46E5),
                                        size: 25,
                                      )
                                  ),

                                  Text(
                                    "الأوامر الأخيرة",
                                    textDirection: TextDirection.rtl,
                                    style: const TextStyle(
                                      fontFamily: 'AlJazeera',
                                      color: Colors.black,
                                      fontWeight: FontWeight.bold,
                                      fontSize: 17,
                                    ),
                                  ),
                                ],
                              ),

                              InkWell(
                                onTap: (){

                                },
                                child: Text(
                                  "عرض الكل",
                                  textDirection: TextDirection.rtl,
                                  style: const TextStyle(
                                    fontFamily: 'AlJazeera',
                                    color: Color(0xFF4F46E5),
                                    fontWeight: FontWeight.bold,
                                    fontSize: 15,
                                  ),
                                ),
                              ),
                            ],
                          ),

                          ////  هنا بجيب البيانات من الداتا بيز مش انا بكتبهم
                          recentOrdersItem(
                              date: '٢٢ أبريل، ٠٣:٠٢ م',
                              category: 'مولد أوامر الصور',
                              description: 'An elegant, symmetrical diamond shape filled with smooth gradients and harmonious blending of the colors #5A00C6 (deep vibrant p',
                            onDelete: (){

                            },
                            onCopy: (){

                            },
                          ),

                          recentOrdersItem(
                              date: '٢٢ أبريل، ٠٣:٠٢ م',
                              category: 'مولد أوامر الصور',
                              description: 'An elegant, symmetrical diamond shape filled with smooth gradients and harmonious blending of the colors #5A00C6 (deep vibrant p',
                            onDelete: (){

                            },
                            onCopy: (){

                            },
                          ),
                        ],
                      ),
                    ),

                  ),
                ),


              ],
            ),
          ]
          ),
        ),
      ),
    );
  }
}


Widget recentOrdersItem({
  required String date,
  required String category,
  required String description,
  required VoidCallback? onDelete,
  required VoidCallback? onCopy,
}) {
  return Container(
    margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 8),
    decoration: BoxDecoration(
      color: const Color(0xFFBEBCE6).withOpacity(0.25),
      borderRadius: BorderRadius.circular(12),
      border: Border.all(color: const Color(0xFFE0E7FF), width: 1.2), // حدود خفيفة
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // السطر العلوي (التاريخ والتاغ)
        Padding(
          padding: const EdgeInsets.all(12.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: const Color(0xFFBEBCE6).withOpacity(0.5),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  category,
                  style: const TextStyle(
                    color: Color(0xFF3F38B7),
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              Text(
                date,
                style: const TextStyle(color: Colors.black38, fontSize: 12),
              ),
            ],
          ),
        ),

        // محتوى النص (العنوان والوصف)
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12.0),
          child: Text(
            "Description: $description",
            maxLines: 3,
            overflow: TextOverflow.ellipsis,
            textAlign: TextAlign.left,
            style: const TextStyle(
              fontSize: 13,
              color: Colors.black38,
              height: 1.4,
            ),
          ),
        ),

        const SizedBox(height: 12),

        // سطر الأزرار السفلي (حذف ونسخ)
        Row(
          children: [
            Expanded(
              child: IconButton(
                icon: const Icon(CupertinoIcons.delete, color: Colors.black38, size: 20),
                onPressed: onDelete,
              ),
            ),
            Container(width: 1, height: 20, color:  Colors.black38), // فاصل رأسي
            Expanded(
              child: IconButton(
                icon: const Icon(CupertinoIcons.doc_on_clipboard, color: Colors.black38, size: 20),
                onPressed: onCopy,
              ),
            ),
          ],
        ),
      ],
    ),
  );
}