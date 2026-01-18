import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:sql_commerc/api_connection/api_connection.dart';
import 'package:sql_commerc/myservies/appwidget.dart';
import 'package:sql_commerc/users/MODEL/user.dart';
import 'package:sql_commerc/users/authentication/login_sereen.dart';
import 'package:http/http.dart' as http;

class SignupSereen extends StatefulWidget {
  const SignupSereen({super.key});

  @override
  State<SignupSereen> createState() => _MyWidgetState();
}

class _MyWidgetState extends State<SignupSereen> {
  var nameController = TextEditingController();

  var emailController = TextEditingController();

  var passwordController = TextEditingController();

  final _formkey = GlobalKey<FormState>();

  validateUserEmail() async {
    try {
      var res = await http.post(
        Uri.parse(API.validataEmail),
        body: {
          'user_email': emailController.text.trim(),
        },
      );

      if (res.statusCode == 200) {
        var resBody = res.body;

        try {
          var resJson = jsonDecode(resBody);

          if (resJson['emailFound'] == true) {
            Fluttertoast.showToast(
              msg: "Email is already in use. Try another email.",
              toastLength: Toast.LENGTH_SHORT,
              gravity: ToastGravity.CENTER,
              backgroundColor: Colors.black,
              textColor: Colors.white,
            );
          } else {
            registerAndSaveUserRecored();
            print("Proceeding to register user.");
          }
        } catch (e) {
          print("JSON Decode Error: $e");
          print("Response: $resBody");
          Fluttertoast.showToast(
            msg: "Invalid response format.",
            toastLength: Toast.LENGTH_SHORT,
            gravity: ToastGravity.CENTER,
            backgroundColor: Colors.black,
            textColor: Colors.white,
          );
        }
      } else {
        Fluttertoast.showToast(
          msg: "Server error with status code: ${res.statusCode}",
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.CENTER,
          backgroundColor: Colors.black,
          textColor: Colors.white,
        );
      }
    } catch (e) {
      Fluttertoast.showToast(
        msg: "Error: $e",
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.CENTER,
        backgroundColor: Colors.black,
        textColor: Colors.white,
      );
      print("Error: $e");
    }
  }

//register and sinup
  registerAndSaveUserRecored() async {
    User userModal = User(
      1,
      nameController.text.trim(),
      emailController.text.trim(),
      passwordController.text.trim(),
    );
    try {
      var res = await http.post(
        Uri.parse(API.signUp),
        body: userModal.toJson(),
      );
      if (res.statusCode == 200) {
        var resBodySinUp = jsonDecode(res.body);
        if (resBodySinUp['success'] == true) {
          print("hi");
          Fluttertoast.showToast(
              msg: "congratulation, you are signUp Successfully ");
          setState(() {
            nameController.clear();
            emailController.clear();
            passwordController.clear();
          });
          Get.to(LoginSereen());
        } else {
          print("hiiiiii");
          Fluttertoast.showToast(msg: "Error Occurred, try again ");
        }
      }
    } catch (e) {
      //print(e.toString());
      Fluttertoast.showToast(msg: e.toString());
      print("22hi");
    }
  }

  bool aeye = true;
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
                    //"assets/images/WhatsApp Image 2024-10-30 at 18.43.12_590e016a.jpg",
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
                              "Sign up",
                              style: AppWidget.boldTestferildStyle(),
                            ),
                            const SizedBox(
                              height: 30,
                            ),
                            TextFormField(
                              controller: nameController,
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return 'please Enter name';
                                }
                                return null;
                              },
                              decoration: InputDecoration(
                                hintText: 'Name',
                                hintStyle: AppWidget.simeboldTestferildStyle(),
                                prefixIcon: const Icon(Icons.person_2_outlined),
                              ),
                            ),
                            const SizedBox(
                              height: 30,
                            ),
                            TextFormField(
                              controller: emailController,
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return 'please Enter E-mail';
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
                              controller: passwordController,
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
                            GestureDetector(
                              onTap: () {
                                if (_formkey.currentState!.validate()) {
                                  //validate the email.
                                  validateUserEmail();
                                  // registerAndSaveUserRecored();
                                }
                              },
                              child: Container(
                                padding: const EdgeInsets.all(10),
                                width: 200,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(18),
                                  gradient: const LinearGradient(
                                    begin: Alignment.topLeft,
                                    end: Alignment.bottomRight,
                                    colors: [
                                      Color.fromARGB(255, 137, 13, 5),
                                      Color.fromARGB(255, 235, 64, 64),
                                    ],
                                  ),
                                ),
                                child: const Center(
                                  child: Text("SIGU UP",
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
                            builder: (context) => const LoginSereen()));
                  },
                  child: Text(
                    "You are already sign up? login.",
                    style: AppWidget.simeboldTestferildStyle(),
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
