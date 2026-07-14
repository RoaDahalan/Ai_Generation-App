import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

class UserStorageServices extends GetxService {
  // اجعليها تفاعلية Rx
  var userName = "".obs;
  var userEmail = "".obs;
  var userBalance = 0.0.obs;

  late SharedPreferences _prefs;

  Future<UserStorageServices> init() async {
    _prefs = await SharedPreferences.getInstance();
    userName.value = _prefs.getString('user_name') ?? "";
    userEmail.value = _prefs.getString('user_email') ?? "";
    userBalance.value = _prefs.getDouble('user_balance') ?? 0.0;
    return this;
  }

  Future<void> updateUserData({String? name, String? email, double? balance}) async {
    if (name != null) {
      userName.value = name;
      await _prefs.setString('user_name', name);
    }
    if (email != null) {
      userEmail.value = email;
      await _prefs.setString('user_email', email);
    }
    if (balance != null) {
      userBalance.value = balance;
      await _prefs.setDouble('user_balance', balance);
    }
  }
}