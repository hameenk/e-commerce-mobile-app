import 'package:flutter/material.dart';
import 'package:sql_commerc/notification_servies.dart';
//import 'package:sql_commerc/notification_services/notification_services.dart';
import 'package:sql_commerc/users/authentication/login_sereen.dart';
import 'package:get/get.dart';
import 'package:sql_commerc/users/fragments/dashdoard_of_fragments.dart';
import 'package:sql_commerc/users/userPreferances/user_preferances.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
//initialize the notification
  NotificationServies().init();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Flutter Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: FutureBuilder(
        future: RememberUserPrefs.readUserinfo(),
        builder: (context, dataSnapShot) {
          if (dataSnapShot.data == null) {
            return LoginSereen();
          } else {
            return DashdoardOfFragments();
          }
        },
      ),
    );
  }
}
