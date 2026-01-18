import 'package:get/get.dart';
import 'package:sql_commerc/users/MODEL/user.dart';
import 'package:sql_commerc/users/userPreferances/user_preferances.dart';

class CurrentUser extends GetxController {
  Rx<User> _currentUser = User(0, '', '', '').obs;
  User get user => _currentUser.value;
  getUserInfo() async {
    User? getUserInfoFromLocalStorage = await RememberUserPrefs.readUserinfo();
    _currentUser.value = getUserInfoFromLocalStorage!;
  }
}
