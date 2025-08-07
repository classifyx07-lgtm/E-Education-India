import 'package:awesome_notifications/awesome_notifications.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'app/app.dart';
import 'common/app_colors.dart';

Future<void> main() async {
  SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
      options: FirebaseOptions(
          apiKey: 'AIzaSyCIC9KDoCtVtIKDWkqqUXxFXZdKHTTQJvw',
          appId: '1:685650565131:android:aef51b4531b6e54c66cf0e',
          messagingSenderId: '685650565131',
          projectId: 'bki-digital-school-6d89c'));
  //AwesomeNotifications().createNotification(content: content)

  AwesomeNotifications().initialize(
      // set the icon to null if you want to use the default app icon
      'resource://mipmap/ic_launcher',
      [
        NotificationChannel(
            channelGroupKey: 'basic_channel_group',
            channelKey: 'basic_channel',
            channelName: 'Basic notifications',
            channelDescription: 'Notification channel for course',
            defaultColor: primaryColor,
            playSound: true,
            importance: NotificationImportance.High,
            ledColor: whiteColor)
      ],
      // Channel groups are only visual and are not required
      channelGroups: [
        NotificationChannelGroup(
          //  channelGroupName: 'basic_channel_group',
          channelGroupName: 'Basic group', channelGroupKey: 'basic_channel',
        )
      ],
      debug: true);
  FirebaseMessaging.onMessage.listen((RemoteMessage message) {
    // Handle foreground message
    print("Message received in foreground: ${message.messageId}");
    final androidNotification = message.notification;
    createNewNotification(androidNotification!);
  });

  requestNotificationPermission();
  runApp(await initializeApp());
}

void createNewNotification(RemoteNotification remoteNotification) async {
  await AwesomeNotifications().createNotification(
      content: NotificationContent(
          displayOnBackground: true,
          displayOnForeground: true,
          id: -1,
          // -1 is replaced by a random number
          channelKey: 'basic_channel',
          title: remoteNotification.title.toString(),
          body: remoteNotification.body.toString(),
          bigPicture: remoteNotification.android?.imageUrl.toString(),
          largeIcon: remoteNotification.android?.imageUrl.toString(),
//'asset://assets/images/balloons-in-sky.jpg',

          notificationLayout: NotificationLayout.BigPicture,
          payload: {'notificationId': '1234567890'}));
  /*actionButtons: [
        NotificationActionButton(key: 'REDIRECT', label: 'Redirect'),
        NotificationActionButton(
            key: 'REPLY',
            label: 'Reply Message',
            requireInputText: true,
            actionType: ActionType.SilentAction),
        NotificationActionButton(
            key: 'DISMISS',
            label: 'Dismiss',
            actionType: ActionType.DismissAction,
            isDangerousOption: true)
      ]);*/
}

void requestNotificationPermission() {
  AwesomeNotifications().isNotificationAllowed().then((isAllowed) {
    if (!isAllowed) {
      AwesomeNotifications().requestPermissionToSendNotifications();
    }
  });
}
