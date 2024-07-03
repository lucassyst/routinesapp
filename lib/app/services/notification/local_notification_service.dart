import 'package:flutter_local_notifications/flutter_local_notifications.dart';

class LocalNotificationService {
  LocalNotificationService();

  final localNotificationService = FlutterLocalNotificationsPlugin();

  Future<void> initialize() async {
    const AndroidInitializationSettings initializationSettingsAndroid = AndroidInitializationSettings('@drawable/notification_icon');
    /*IOSInitializationSettings initializationSettingsIOS = IOSInitializationSettings(
      requestAlertPermission: true,
      requestBadgePermission: true,
      requestSoundPermission: true,
      onDidReceiveLocalNotification: onDidReceiveLocalNotification,
    );*/

    final InitializationSettings settings = InitializationSettings(android: initializationSettingsAndroid);

    await localNotificationService.initialize(settings);
  }

  Future<NotificationDetails> notificationDetails() async {
    const AndroidNotificationDetails androidNotificationDetails = AndroidNotificationDetails(
      'your channel id',
      'your channel name',
      channelDescription: 'your channel description',
      importance: Importance.max,
      priority: Priority.high,
      playSound: true,
    );

    return const NotificationDetails(android: androidNotificationDetails);
  }

  Future<void> showNotification({required int id, required String title, required String body, required String payload}) async {
    final notificationDetails = await this.notificationDetails();
    await localNotificationService.show(id, title, body, notificationDetails, payload: payload);
  }

  void onDidReceiveLocalNotification(int id, String title, String body, String payload) {
    print('id $id');
  }

  void onSelectNotification(String? payload) {
    if (payload != null) {
      print('notification payload: $payload');
    }
  }
}