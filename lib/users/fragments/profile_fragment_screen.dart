import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sql_commerc/users/authentication/login_sereen.dart';
//import 'package:http/http.dart';
import 'package:sql_commerc/users/userPreferances/current_user.dart';
import 'package:sql_commerc/users/userPreferances/user_preferances.dart';

class ProfileFragmentScreen extends StatelessWidget {
  final CurrentUser currentUser = Get.put(CurrentUser());

  signoutuser() async {
    var resultResponse = await Get.dialog(AlertDialog(
      backgroundColor: Colors.white,
      title: Text(
        "sign out?",
        style: TextStyle(
          color: Colors.black,
        ),
      ),
      content: Text("Are you sure you want to sign out?",
          style: TextStyle(
            color: Colors.black,
          )),
      actions: [
        TextButton(
          onPressed: () {
            Get.back();
          },
          child: Text(
            "NO",
            style: TextStyle(
              color: Colors.black,
            ),
          ),
        ),
        TextButton(
          onPressed: () {
            Get.back(result: "loggedout");
          },
          style: TextButton.styleFrom(
            backgroundColor: Colors.red,
          ),
          child: Text(
            "YES",
            style: TextStyle(
              color: Colors.black,
            ),
          ),
        ),
      ],
    ));

    if (resultResponse == "loggedout") {
      //remove user data.and navigate to login screen.
      RememberUserPrefs.removeUserdata().then((value) {
        Get.off(LoginSereen());
      });
      // Navigate to login screen.
    }
  }

  Widget userInfoItemProfile(IconData iconData, String userData) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 30, vertical: 0),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          color: Colors.grey,
        ),
        padding: const EdgeInsets.symmetric(
          horizontal: 10,
          vertical: 8,
        ),
        child: Row(
          children: [
            Icon(
              iconData,
              size: 30,
              color: Colors.black,
            ),
            SizedBox(
              width: 10,
            ),
            Text(
              userData,
              style: const TextStyle(
                fontSize: 15,
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: ListView(
        children: [
          SizedBox(
            height: 40,
          ),
          Center(
            child: Image.asset(
              "assets/images/WhatsApp Image 2025-02-01 at 11.07.23_8879ff4d.jpg",
              width: 240,
            ),
          ),
          SizedBox(
            height: 30,
          ),
          userInfoItemProfile(Icons.person, currentUser.user.user_name),
          SizedBox(
            height: 15,
          ),
          userInfoItemProfile(Icons.email, currentUser.user.user_email),
          SizedBox(
            height: 20,
          ),
          Center(
            child: Material(
              color: Colors.redAccent,
              borderRadius: BorderRadius.circular(8),
              child: InkWell(
                onTap: () {
                  signoutuser();
                },
                borderRadius: BorderRadius.circular(32),
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 30, vertical: 12),
                  child: Text(
                    "Sign out",
                    style: TextStyle(
                      color: const Color.fromARGB(255, 0, 0, 0),
                      fontSize: 20,
                    ),
                  ),
                ),
              ),
            ),
          )
        ],
      ),
    );
  }
}
