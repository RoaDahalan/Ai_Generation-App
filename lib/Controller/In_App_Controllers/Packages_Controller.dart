import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

class PackagesController extends GetxController {
  PageController pageController = PageController(viewportFraction: 0.85); // لجعل جزء من الكروت الجانبية يظهر

  // قائمة تحتوي على بيانات الباقات كاملة
  final List<Map<String, dynamic>> packagesData = [
    {
      "image":'images/packages_images/free_package.png',
      "title": "ابدأ رحلتك مجاناً لمدة 7 ايام",
      "description": "وصول كامل لجميع المميزات المتقدمة دون الحاجة لبيانات الدفع. ثق بنا، سذهلك النتيجة.",
      "price": "",
      "features": [],
      "buttonText":" ابدأ التجربة المجانية",
      "color": Color(0xFF4F46E5),
    },
    {
      "image":'images/packages_images/basic_package.png',
      "title": "الباقة الأساسية",
      "description": "الباقة الأساسية مع 150 رصيد شهرياً",
      "price": "4.5\$ شهرياً",
      "features": ["مدة شهر" , "150 رصيد", "بدون إعلانات", "خدمات النصوص",
        "خدمات الصور" , "خدمات الفيديو" , "ميزات التجارة الإلكترونية",
        "حتى 2000 حرف للإدخال", "إدخال صوتي (تحويل الكلام إلى نص)" , "مكتبة الأوامر السرية" ,
            "تصدير الأوامر كملف TXT" , "وصول حصري للتحديثات" , "دعم فني سريع"
      ],
      "buttonText":"اشترك الآن",
      "color": Color(0xFF4F46E5),
    },
    {
      "image":'images/packages_images/advanced_package.png',
      "title": "الباقة المتقدمة",
      "description": "الباقة المتقدمة مع 350 رصيد شهرياً",
      "price": "49.99\$ سنوياً",
      "features": ["مدة شهر" , "350 رصيد", "بدون إعلانات", "خدمات النصوص",
        "خدمات الصور" , "خدمات الفيديو" , "ميزات التجارة الإلكترونية",
        "حتى 2000 حرف للإدخال", "إدخال صوتي (تحويل الكلام إلى نص)" , "مكتبة الأوامر السرية" ,
        "تصدير الأوامر كملف TXT" , "وصول حصري للتحديثات" , "دعم فني سريع"
      ],
      "buttonText":"اشترك الآن",
      "color": Color(0xFF4F46E5),
    },
    {
      "image":'images/packages_images/advanced_package.png',
      "title": "الباقة السنوية",
      "description": "الباقة السنوية مع 5250 رصيد شهريا",
      "price": "69.99\$ سنوياً",
      "features": ["مدة 365 يوم" , "5250 رصيد", "بدون إعلانات", "خدمات النصوص",
        "خدمات الصور" , "خدمات الفيديو" , "ميزات التجارة الإلكترونية",
        "حتى 2000 حرف للإدخال", "إدخال صوتي (تحويل الكلام إلى نص)" , "مكتبة الأوامر السرية" ,
        "تصدير الأوامر كملف TXT" , "وصول حصري للتحديثات" , "دعم فني سريع" ,
        "توليد أوامر على مستوى خبير" , "خدمة لوحة أوامر الفيديو المتقدمة"
      ],
      "buttonText":"اشترك الآن",
      "color": Color(0xFF8B5CF6),
      "isGradient": true, // لتمييز الإطار
    },
  ];
}