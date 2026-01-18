import 'package:flutter_local_notifications/flutter_local_notifications.dart';

class NotificationServies {
  final notifivantinsplagin = FlutterLocalNotificationsPlugin();
  bool _initialized = false;
  bool get initialized => _initialized;
//initilize the notification
  Future<void> init() async {
    if (_initialized) return; //prevent re-initialization.
//prepare the android initialization settings
    const initsettingsAndroig =
        AndroidInitializationSettings('@mipmap/ic_launcher');
    //prepare the ios initialization settings
    const initsettingsIos = DarwinInitializationSettings(
      requestAlertPermission: true,
      requestBadgePermission: true,
      requestSoundPermission: true,
    );
    //initialize the settings
    final initSettings = InitializationSettings(
      android: initsettingsAndroig,
      iOS: initsettingsIos,
    );
    //finally initialize the notification
    await notifivantinsplagin.initialize(initSettings);
  }

//NOTIFICATION   details
  NotificationDetails notificationDetails() {
    return const NotificationDetails(
      android: AndroidNotificationDetails(
        "channel id",
        "channel name",
        channelDescription: "channel description",
        importance: Importance.max,
        priority: Priority.high,
      ),
      iOS: DarwinNotificationDetails(),
    );
  }

//SHOW NOTIFICATION
  Future<void> showNotification({
    int id = 0,
    String? title,
    String? body,
  }) async {
    return notifivantinsplagin.show(
      id,
      title,
      body,
      notificationDetails(),
    );
  }
}
