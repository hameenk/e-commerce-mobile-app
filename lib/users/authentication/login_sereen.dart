import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:sql_commerc/admin/adminloginpage.dart';
import 'package:sql_commerc/api_connection/api_connection.dart';
//import 'package:get/get.dart';
import 'package:sql_commerc/myservies/appwidget.dart';
import 'package:sql_commerc/users/MODEL/user.dart';
import 'package:sql_commerc/users/authentication/forgotpassword.dart';
import 'package:sql_commerc/users/authentication/signup_sereen.dart';
import 'package:http/http.dart' as http;
import 'package:sql_commerc/users/fragments/dashdoard_of_fragments.dart';
import 'package:sql_commerc/users/userPreferances/user_preferances.dart';

class LoginSereen extends StatefulWidget {
  const LoginSereen({super.key});

  @override
  State<LoginSereen> createState() => _LoginSereenState();
}

class _LoginSereenState extends State<LoginSereen> {
  var useremailcontroller = TextEditingController();
  var userpasswordcontroller = TextEditingController();
  final _formkey = GlobalKey<FormState>();
  bool aeye = false;
  loginUserNow() async {
    try {
      var res = await http.post(
        Uri.parse(API.Login),
        body: {
          "user_email": useremailcontroller.text.trim(),
          "user_password": userpasswordcontroller.text.trim(),
        },
      );
      if (res.statusCode ==
          200) //formflutter app connection with api to server -success.
      {
        var resBodyoflogin = jsonDecode(res.body);

        if (resBodyoflogin['success'] == true) {
          Fluttertoast.showToast(msg: " you are log din Successfully ");

          User userInfom = User.fromJson(resBodyoflogin["userData"]);

          //saveuserinfo to local storage using shared prefrences.
          await RememberUserPrefs.storeUserinfo(userInfom);
          Future.delayed(Duration(milliseconds: 2000), () {
            //navigate to use get.
            Get.to(DashdoardOfFragments());
          });
        } else {
          print("login error ::" + resBodyoflogin['message']);
          Fluttertoast.showToast(
              msg: "plase write correct password and email, try again ");
        }
      }
    } catch (e) {
      print("ERROR ::" + e.toString());
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Stack(
          children: [
            Container(
              width: MediaQuery.of(context).size.width,
              height: MediaQuery.of(context).size.height / 2.5,
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    Color.fromARGB(255, 137, 13, 5),
                    Color.fromARGB(255, 235, 64, 64),
                  ],
                ),
              ),
            ),
            Container(
              margin: EdgeInsets.only(
                  top: MediaQuery.of(context).size.height / 2.8),
              height: MediaQuery.of(context).size.height,
              width: MediaQuery.of(context).size.width,
              decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(25),
                      topRight: Radius.circular(25))),
              child: const Text(""),
            ),
            Container(
              margin: const EdgeInsets.only(top: 60.0, left: 20, right: 20),
              child: Column(children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(20),
                  child: Image.asset(
                    "assets/images/gpt.jpg",
                    width: MediaQuery.of(context).size.width / 2,
                    fit: BoxFit.cover,
                  ),
                ),
                const SizedBox(
                  height: 50.0,
                ),
                Material(
                  elevation: 5.0,
                  borderRadius: BorderRadius.circular(20),
                  child: Padding(
                    padding: const EdgeInsets.all(20.0),
                    child: Container(
                      width: MediaQuery.of(context).size.width,
                      height: MediaQuery.of(context).size.width / 1,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Form(
                        key: _formkey,
                        child: Column(
                          children: [
                            const SizedBox(
                              height: 30,
                            ),
                            Text(
                              "Login",
                              style: AppWidget.boldTestferildStyle(),
                            ),
                            const SizedBox(
                              height: 30,
                            ),
                            TextFormField(
                              controller: useremailcontroller,
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return 'please Enter Email';
                                }
                                return null;
                              },
                              decoration: InputDecoration(
                                  hintText: 'Email',
                                  hintStyle:
                                      AppWidget.simeboldTestferildStyle(),
                                  prefixIcon: const Icon(Icons.email_outlined)),
                            ),
                            const SizedBox(
                              height: 30,
                            ),
                            TextFormField(
                              controller: userpasswordcontroller,
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return 'please Enter password';
                                }
                                return null;
                              },
                              obscureText: aeye,
                              decoration: InputDecoration(
                                hintText: 'password',
                                hintStyle: AppWidget.simeboldTestferildStyle(),
                                prefixIcon: const Icon(Icons.password_outlined),
                                suffixIcon: GestureDetector(
                                  onTap: () {
                                    if (aeye == true) {
                                      aeye = false;
                                    } else {
                                      aeye = true;
                                    }
                                    setState(() {});
                                  },
                                  child: Icon(aeye
                                      ? Icons.remove_red_eye
                                      : Icons.visibility_off),
                                ),
                              ),
                            ),
                            Spacer(),
                            Padding(
                              padding: const EdgeInsets.only(right: 20.0),
                              child: GestureDetector(
                                onTap: () {
                                  Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                          builder: (context) =>
                                              const Forgotpassword()));
                                },
                                child: Container(
                                  alignment: Alignment.topRight,
                                  child: Text(
                                    "forgort password?",
                                    style: AppWidget.simeboldTestferildStyle(),
                                  ),
                                ),
                              ),
                            ),
                            Spacer(),
                            GestureDetector(
                              onTap: () {
                                //if (_formkey.currentState!.validate()) {
                                //setState(() {
                                // email = useremailcontroller.text;
                                //password = userpasswordcontroller.text;
                                //});
                                //}
                                //userlogin();

                                if (_formkey.currentState!.validate()) {
                                  //validate the email.

                                  loginUserNow();
                                  print("login button pressed");
                                }
                                print("logibutton");
                              },
                              child: Container(
                                padding: const EdgeInsets.all(10),
                                width: 200,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(18),
                                  color: Color.fromARGB(255, 137, 13, 5),
                                ),
                                child: const Center(
                                  child: Text("LOGIN",
                                      style: TextStyle(
                                          color: Color.fromARGB(
                                              255, 255, 255, 255),
                                          fontSize: 22)),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(
                  height: 23,
                ),
                GestureDetector(
                  onTap: () {
                    Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) => const SignupSereen()));
                  },
                  child: Text(
                    "Don,t have account? sign up",
                    style: AppWidget.simeboldTestferildStyle(),
                  ),
                ),
                SizedBox(
                  height: 110,
                ),
                GestureDetector(
                  onTap: () {
                    Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) => const AdminLoginSereen()));
                  },
                  child: Row(
                    children: [
                      SizedBox(
                        width: 57,
                      ),
                      Text(
                        "i am admin of the app?",
                        style: TextStyle(
                          color: const Color.fromARGB(183, 158, 158, 158),
                          fontSize: 18,
                          //fontWeight: FontWeight.bold
                        ),
                      ),
                      Text(
                        " sign up",
                        style: TextStyle(
                          color: const Color.fromARGB(183, 114, 127, 242),
                          fontSize: 18,
                          //fontWeight: FontWeight.bold
                        ),
                      ),
                    ],
                  ),
                )
              ]),
            )
          ],
        ),
      ),
    );
  }
}
