import 'dart:async';

import 'package:flutter/material.dart';
import 'package:gif/gif.dart';
import 'package:page_transition/page_transition.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../common/prefmanager.dart';
import '../../common/routes.dart';
import '../../network/Constants.dart';
import '../dashboard/dashboard.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {

  @override
  void initState() {
    getPermissions();
    super.initState();

  }

  @override
  void dispose() {
    super.dispose();
  }

  getPermissions() async {
    await [
      Permission.storage,
      Permission.camera,
      Permission.notification,
      Permission.videos,
      Permission.photos,
      Permission.accessMediaLocation,
      // Permission.manageExternalStorage,

    ].request();
  }

  Future<void> navigationPage() async {
    var pref = await SharedPreferences.getInstance();
    await PrefManager.getBooleanValue(Constants.isLoggedIn).then((value) async {
      if (value) {
        Navigator.of(context).pushReplacement(PageTransition(
            child: Dashboard(),
            type: PageTransitionType.rightToLeft,
            duration: Duration(seconds: 1)));
      } else {
        await PrefManager.getBooleanValue(Constants.isOldUser).then((value) {
          if (value) {
            Navigator.of(context).pushReplacementNamed(Routes.login);
          } else {
            Navigator.of(context).pushReplacementNamed(Routes.onBoardingLand);
          }
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
          body: Gif(
        fit: BoxFit.fill,
        autostart: Autostart.loop,
        useCache: true,
        onFetchCompleted: () {
          setState(() {
            Timer(const Duration(seconds: 2), navigationPage);
          });

        },
        duration: Duration(seconds: 2),
        height: double.infinity,
        placeholder: (context) =>
            const Center(child: CircularProgressIndicator()),
        image: const AssetImage('assets/images/splash.jpeg'),
      )),
    );
  }
}
