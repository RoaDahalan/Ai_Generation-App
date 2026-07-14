import 'package:generate_ai/Controller/Ai_Tools_Controllers/AdvancedVideoPrompt_Controller.dart';
import 'package:generate_ai/Controller/Ai_Tools_Controllers/Ai_Humanizer_Controller.dart';
import 'package:generate_ai/Controller/Ai_Tools_Controllers/Ai_Text_Detector_Controller.dart';
import 'package:generate_ai/Controller/Ai_Tools_Controllers/ImagePrompt_Controller.dart';
import 'package:generate_ai/Controller/Ai_Tools_Controllers/Image_To_Prompt_Controller.dart';
import 'package:generate_ai/Controller/Ai_Tools_Controllers/Image_To_Text_Controller.dart';
import 'package:generate_ai/Controller/Ai_Tools_Controllers/NanoPanana_Controller.dart';
import 'package:generate_ai/Controller/Ai_Tools_Controllers/ProductCatalog_Controller.dart';
import 'package:generate_ai/Controller/Ai_Tools_Controllers/PromptGeneration_Controller.dart';
import 'package:generate_ai/Controller/Ai_Tools_Controllers/TextChecker_Controller.dart';
import 'package:generate_ai/Controller/Ai_Tools_Controllers/Two_Images_Prompt_Controller.dart';
import 'package:generate_ai/Controller/Ai_Tools_Controllers/VideoPrompt_Controller.dart';
import 'package:generate_ai/Controller/ForgetPass_Controllers/NewPass_Controller.dart';
import 'package:generate_ai/Controller/In_App_Controllers/CommonQuestions_Controller.dart';
import 'package:generate_ai/Controller/In_App_Controllers/NavigationPage_Controller.dart';
import 'package:generate_ai/Controller/In_App_Controllers/Packages_Controller.dart';
import 'package:generate_ai/Controller/In_App_Controllers/Profile_Controller.dart';
import 'package:generate_ai/Controller/In_App_Controllers/SelectLanguage_Controller.dart';
import 'package:generate_ai/Controller/In_App_Controllers/ServicesPage_Controller.dart';
import 'package:generate_ai/Controller/In_App_Controllers/SupportCommunicate_Controller.dart';
import 'package:generate_ai/Controller/LoginController.dart';
import 'package:generate_ai/Controller/OnBoardingController.dart';
import 'package:generate_ai/Controller/RegisterController.dart';
import 'package:generate_ai/Services/User_Storage_Services.dart';
import 'package:get/get.dart';

class Mybinding extends Bindings {
  @override
  void dependencies() {
    Get.put(NavigationController(), permanent: true);
    Get.put(ProfileController(), permanent: true);

    //  لتوفير موارد الجهاز
    Get.lazyPut(() => Onboardingcontroller(), fenix: true);
    Get.lazyPut(() => Logincontroller(), fenix: true);
    Get.lazyPut(() => Registercontroller(), fenix: true);
    Get.lazyPut(() => NewpassController(), fenix: true);
    Get.lazyPut(() => ServicespageController(), fenix: true);
    Get.lazyPut(() => CommonquestionsController(), fenix: true);
    Get.lazyPut(() => Supportontroller(), fenix: true);
    Get.lazyPut(() => SelectlanguageController(), fenix: true);
    Get.lazyPut(() => PackagesController(), fenix: true);
    Get.lazyPut(() => UserStorageServices(), fenix: true);
    Get.lazyPut(() => PromptgenerationController(), fenix: true);
    Get.lazyPut(() => ImagepromptController(), fenix: true);
    Get.lazyPut(() => VideopromptController(), fenix: true);
    Get.lazyPut(() => AdvancedvideopromptController(), fenix: true);
    Get.lazyPut(() => NanopananaController(), fenix: true);
    Get.lazyPut(() => ProductcatalogController(), fenix: true);
    Get.lazyPut(() => TextcheckerController(), fenix: true);
    Get.lazyPut(() => AiTextDetectorController(), fenix: true);
    Get.lazyPut(() => AiHumanizerController(), fenix: true);
    Get.lazyPut(() => ImageToPromptController(), fenix: true);
    Get.lazyPut(() => TwoImagesPromptController(), fenix: true);
    Get.lazyPut(() => ImageToTextController(), fenix: true);
  }
}
