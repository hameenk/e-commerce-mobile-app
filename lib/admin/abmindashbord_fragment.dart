import 'package:flutter/material.dart';
import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:get/get_state_manager/src/simple/get_state.dart';
import 'package:sql_commerc/admin/admin_uplord_items.dart';
import 'package:sql_commerc/admin/adminprofile.dart';
import 'package:sql_commerc/admin/order_notification.dart';
import 'package:sql_commerc/admin/product_item.dart';

class admindashdoard extends StatelessWidget {
  //final CurrentUser _rememberCurrentUser = Get.put(CurrentUser());

  final List<Widget> _fragmentScreens = [
    AdminUplordItems(),
    OrderNotification(),
    ProductItem(),
    Adminprofile(),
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
      //init: CurrentUser(),
      //initState: (currentState) {
      // _rememberCurrentUser.getUserInfo();
      builder: (controller) {
        return Scaffold(
          backgroundColor: const Color.fromARGB(255, 0, 0, 0),
          body:
              SafeArea(child: Obx(() => _fragmentScreens[_indexNumber.value])),
          bottomNavigationBar: Obx(
            () => BottomNavigationBar(
              currentIndex: _indexNumber.value,
              onTap: (value) {
                _indexNumber.value = value;
              },
              showSelectedLabels: true,
              showUnselectedLabels: true,
              selectedItemColor: const Color.fromARGB(255, 0, 0, 0),
              unselectedItemColor: const Color.fromARGB(255, 53, 53, 53),
              items: List.generate(
                4,
                (index) {
                  var navBtnProperty = _navigetionButtonsPropertiens[index];
                  return BottomNavigationBarItem(
                      backgroundColor: const Color.fromARGB(255, 255, 255, 255),
                      icon: Icon(navBtnProperty["non_action_icon"]),
                      activeIcon: Icon(navBtnProperty["active_icon"]),
                      label: navBtnProperty["label"]);
                },
              ),
            ),
          ),
        );
      },
    );
  }
}
