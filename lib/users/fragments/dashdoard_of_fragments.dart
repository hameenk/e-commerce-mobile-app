import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sql_commerc/users/fragments/favorite_fragment.dart';
import 'package:sql_commerc/users/fragments/home_fragment.dart';
import 'package:sql_commerc/users/fragments/wallet_fragment.dart';
import 'package:sql_commerc/users/fragments/profile_fragment_screen.dart';
import 'package:sql_commerc/users/userPreferances/current_user.dart';

class DashdoardOfFragments extends StatelessWidget {
  final CurrentUser _rememberCurrentUser = Get.put(CurrentUser());

  final List<Widget> _fragmentScreens = [
    HomeFragment(),
    FavoriteFragment(),
    Wallet(),
    ProfileFragmentScreen(),
  ];
  final List _navigetionButtonsPropertiens = [
    {
      "active_icon": Icons.home,
      "non_action_icon": Icons.home_outlined,
      "label": "Home",
    },
    {
      "active_icon": Icons.favorite,
      "non_action_icon": Icons.favorite_border,
      "label": "faverite",
    },
    {
      "active_icon": Icons.payments,
      "non_action_icon": Icons.payments_outlined,
      "label": "order",
    },
    {
      "active_icon": Icons.person,
      "non_action_icon": Icons.person_outline,
      "label": "profile",
    }
  ];
  final RxInt _indexNumber = 0.obs;
  @override
  Widget build(BuildContext context) {
    return GetBuilder(
        init: CurrentUser(),
        initState: (currentState) {
          _rememberCurrentUser.getUserInfo();
        },
        builder: (controller) {
          return Scaffold(
            backgroundColor: const Color.fromARGB(255, 0, 0, 0),
            body: SafeArea(
                child: Obx(() => _fragmentScreens[_indexNumber.value])),
            bottomNavigationBar: Obx(() => BottomNavigationBar(
                  currentIndex: _indexNumber.value,
                  onTap: (value) {
                    _indexNumber.value = value;
                  },
                  showSelectedLabels: true,
                  showUnselectedLabels: true,
                  selectedItemColor: const Color.fromARGB(255, 0, 0, 0),
                  unselectedItemColor: const Color.fromARGB(255, 53, 53, 53),
                  items: List.generate(4, (index) {
                    var navBtnProperty = _navigetionButtonsPropertiens[index];
                    return BottomNavigationBarItem(
                        backgroundColor:
                            const Color.fromARGB(255, 255, 255, 255),
                        icon: Icon(navBtnProperty["non_action_icon"]),
                        activeIcon: Icon(navBtnProperty["active_icon"]),
                        label: navBtnProperty["label"]);
                  }),
                )),
          );
        });
  }
}
