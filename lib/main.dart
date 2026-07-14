import 'package:flutter/material.dart';
import 'package:generate_ai/Controller/OnBoardingController.dart';
import 'package:generate_ai/Services/User_Storage_Services.dart';
import 'package:generate_ai/Utils/MyBinding.dart';
import 'package:generate_ai/View/In_App/Home_Page.dart';
import 'package:generate_ai/View/In_App/Navigation_Page.dart';
import 'package:generate_ai/View/In_App/Packages_Page.dart';
import 'package:generate_ai/View/In_App/Profile_Screens/CommonQuestions_Page.dart';
import 'package:generate_ai/View/In_App/Profile_Screens/Profile_Page.dart';
import 'package:generate_ai/View/In_App/Services_Page.dart';
import 'package:generate_ai/View/LoginScreen.dart';
import 'package:generate_ai/View/OnBoarding.dart';
import 'package:generate_ai/View/Register_Pages/Register_Screen.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

SharedPreferences? prefs ;
final supabase = Supabase.instance.client;

final storage = Get.find<UserStorageServices>();


void main() async {

  WidgetsFlutterBinding.ensureInitialized();
  prefs = await SharedPreferences.getInstance();

  await Get.putAsync(() => UserStorageServices().init());
  final storage = Get.find<UserStorageServices>();


  await Supabase.initialize(
    url: 'https://wylihyfaeylqpbqhgoti.supabase.co',
    anonKey: 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6Ind5bGloeWZhZXlscXBicWhnb3RpIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NzgxMDMyNjEsImV4cCI6MjA5MzY3OTI2MX0.OMOM6bd3EGgAfNeRx9rSZcBxsQaFiOpJpso3QIYuY2w',
  );

  if (Supabase.instance.client.auth.currentSession != null) {
    // الدالة عرفتها في الاسفل
    await saveUserDataToLocal();
  }

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {

    var isComplete = prefs?.getBool(Onboardingcontroller.prefBoardingComplete);
    bool onboardingDone = isComplete ?? false;
    final session = Supabase.instance.client.auth.currentSession;

    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      initialBinding: Mybinding(),
      theme: ThemeData(
          useMaterial3: true,
          fontFamily: 'AlJazeera'
      ),
      home: onboardingDone
          ? (session != null ? NavigationPage() : Loginscreen())
          : Onboarding(),
      getPages: [
        GetPage(name: '/login', page: () => Loginscreen()),
        GetPage(name: '/onboarding', page: () => Onboarding()),
        GetPage(name: '/home', page: () => HomePage()),
        GetPage(name: '/register', page: () => RegisterScreen()),
        GetPage(name: '/navigation', page: () => NavigationPage()),
        GetPage(name: '/packages', page: () => PackagesPage()),
        GetPage(name: '/services', page: () => ServicesPage()),
        GetPage(name: '/profile', page: () => ProfilePage()),
        GetPage(name: '/services', page: () => ServicesPage()),
        GetPage(name: '/commonQuestions', page: () => CommonquestionsPage()),
      ],
    );
  }
}

///////////////////////////////////////////////////
Future<void> saveUserDataToLocal() async {
  final user = Supabase.instance.client.auth.currentUser;
  final storage = Get.find<UserStorageServices>(); // الوصول للخدمة

  if (user != null) {
    try {
      final response = await Supabase.instance.client
          .from('profiles')
          .select('full_name ')
          .eq('id', user.id)
          .single();

      if (response != null) {
        await storage.updateUserData(
          name: response['full_name'],
          email: user.email,
          // balance: (response['balance'] ?? 0.0).toDouble(),
        );
      }
    } catch (e) {
      print("Error fetching profile: $e");
    }
  }
}