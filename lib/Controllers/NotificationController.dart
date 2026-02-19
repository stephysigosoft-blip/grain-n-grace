import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';
import 'package:rxdart/rxdart.dart';

class NotificationController extends GetxController {
  final notificationsPlugin = FlutterLocalNotificationsPlugin();
  final BehaviorSubject<String> behaviorSubject = BehaviorSubject();

  void initialize() {
    // Initialization  setting for android
    const InitializationSettings initializationSettingsAndroid =
        InitializationSettings(
            android: AndroidInitializationSettings("@drawable/ic_launcher"));
    notificationsPlugin.initialize(
      settings: initializationSettingsAndroid,
      // to handle event when we receive notification
      onDidReceiveNotificationResponse: (details) {
        if (details.input != null) {}
      },
    );
  }

  Future<void> display() async {
    // To display the notification in device
    try {
      final id = DateTime.now().millisecondsSinceEpoch ~/ 1000;
      NotificationDetails notificationDetails = NotificationDetails(
        android: AndroidNotificationDetails("Channel Id", "Main Channel",
            groupKey: "gfg",
            color: Colors.green,
            importance: Importance.max,
            sound: RawResourceAndroidNotificationSound("gfg"),

            // different sound for
            // different notification
            playSound: true,
            priority: Priority.high),
      );
      await notificationsPlugin.show(
          id: id,
          title: "Grain and Grace",
          body: "Downloading...",
          notificationDetails: notificationDetails,
          payload: "Downloading...");
    } catch (e) {
      debugPrint(e.toString());
    }

    void selectNotification(String? payload) {
      if (payload != null && payload.isNotEmpty) {
        behaviorSubject.add(payload);
      }
    }
  }
}
