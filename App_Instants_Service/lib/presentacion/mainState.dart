import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:instant_service/presentacion/home/main_screen.dart';
import 'package:flutter/foundation.dart';

import 'dart:io';
import 'package:instant_service/presentacion/splash/load.dart';
import 'package:instant_service/presentacion/themes/theme.dart';
import 'package:instant_service/src/models/sessionModel.dart';
import 'package:instant_service/src/providers/categoryProvider.dart';
import 'package:instant_service/src/providers/newProvider.dart';
import 'package:instant_service/src/providers/notificatonProvider.dart';
import 'package:instant_service/src/providers/paymentProvider.dart';
import 'package:instant_service/src/providers/planProvider.dart';
import 'package:instant_service/src/providers/profileProvider.dart';
import 'package:instant_service/src/providers/reservaProvider.dart';
import 'package:instant_service/src/providers/servicesProvider.dart';
import 'package:instant_service/src/providers/servicesUserProvider.dart';
import 'package:provider/provider.dart';

GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

/// Create a [AndroidNotificationChannel] for heads up notifications
AndroidNotificationChannel? channel;

/// Initialize the [FlutterLocalNotificationsPlugin] package.
FlutterLocalNotificationsPlugin? flutterLocalNotificationsPlugin;
void _enablePlatformOverrideForDesktop() {
  if (!kIsWeb && (Platform.isWindows || Platform.isLinux)) {
    debugDefaultTargetPlatformOverride = TargetPlatform.fuchsia;
  }
}

// ignore: must_be_immutable
class ProviderSessionUI extends StatelessWidget {
  GlobalKey<NavigatorState> _mainNavigatorKey = GlobalKey<NavigatorState>();
  Session session = new Session();
  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
        create: (_) => Session(),
        child: MultiProvider(
            providers: [
              ChangeNotifierProvider<CategoryServiceProvider>(
                  create: (_) => CategoryServiceProvider()),
              ChangeNotifierProvider<ServiceProvider>(
                  create: (_) => ServiceProvider()),
              ChangeNotifierProvider<NewProvider>(create: (_) => NewProvider()),
              ChangeNotifierProvider<PlanProvider>(
                  create: (_) => PlanProvider()),
              ChangeNotifierProvider<ServiceUserProvider>(
                  create: (_) => ServiceUserProvider()),
              ChangeNotifierProvider<ProfileProvider>(
                  create: (_) => ProfileProvider()),
              ChangeNotifierProvider<ReservaProvider>(
                  create: (_) => ReservaProvider()),
              ChangeNotifierProvider<NotificationProvider>(
                  create: (_) => NotificationProvider()),
              ChangeNotifierProvider<PaymentProvider>(
                  create: (_) => PaymentProvider()),
            ],
            child: MaterialApp(
                navigatorKey: _mainNavigatorKey,
                title: 'InstantServices',
                debugShowCheckedModeBanner: false,
                theme: reserveTheme,
                home: MainThemingAndState() //Sports_Stage(),

                )));
  }
}

class MainThemingAndState extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    var providerSession = Provider.of<Session>(context, listen: false);
    providerSession.getNotificacion();
    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      RemoteNotification? notification = message.notification;
      AndroidNotification? android = message.notification?.android;
      if (notification != null && android != null) {
        providerSession.setNotificacion();
        flutterLocalNotificationsPlugin!.show(
            notification.hashCode,
            notification.title,
            notification.body,
            NotificationDetails(
              android: AndroidNotificationDetails(
                channel!.id,
                channel!.name,
                icon: 'launch_background',
              ),
            ));
      }
    });
    _enablePlatformOverrideForDesktop();
    FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
      Navigator.push(navigatorKey.currentState!.context,
          new MaterialPageRoute(builder: (context) => MainScreen()));
    });
    Provider.debugCheckInvalidValueType = null;
    return Splash();
  }
}


//
