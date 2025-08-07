import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

import '../common/app_colors.dart';
import '../common/routes.dart';

Future<Widget> initializeApp() async {
  WidgetsFlutterBinding.ensureInitialized();
  HttpOverrides.global = MyHttpOverrides();

  if (!kIsWeb) {
    await SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
    SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarBrightness: Brightness.dark,
        statusBarIconBrightness: Brightness.dark));

    //await Firebase.initializeApp();

    if (defaultTargetPlatform == TargetPlatform.android) {}
  }

  return const MyApp();
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      builder: (context, widget) {
        return ScrollConfiguration(
            behavior: GlobalScrollBehavior(), child: widget!);
      },
      theme: ThemeData(
          scaffoldBackgroundColor: whiteColor,
          // useMaterial3: false,
          fontFamily: 'Quicksand',
          iconTheme: const IconThemeData(
            color: blackColor,
          ),
          colorScheme: Theme.of(context).colorScheme.copyWith(
                primary: primaryColor,
                secondary: whiteColor,
                error: errorColor,
                onPrimary: whiteColor,
                onSecondary: blackColor,
              )),
      initialRoute: Routes.splash,
      onGenerateRoute: Routes.onGenerateRouted,
    );
  }
}

class GlobalScrollBehavior extends ScrollBehavior {
  @override
  ScrollPhysics getScrollPhysics(BuildContext context) {
    return const BouncingScrollPhysics();
  }
}

class MyHttpOverrides extends HttpOverrides {
  @override
  HttpClient createHttpClient(SecurityContext? context) {
    return super.createHttpClient(context)
      ..badCertificateCallback =
          (X509Certificate cert, String host, int port) => true;
  }
}
