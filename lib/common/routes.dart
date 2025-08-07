import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:rainboweduzone/common/webview.dart';
import 'package:rainboweduzone/ui/dashboard/nonpurchasecourses/NonPurchaseCoursesScreen.dart';
import 'package:rainboweduzone/ui/dashboard/profile/kycScreen.dart';
import 'package:rainboweduzone/ui/dashboard/profile/profile.dart';

import '../ui/dashboard/dashboard.dart';
import '../ui/dashboard/my_courses/MyCoursesScreen.dart';
import '../ui/dashboard/notification/notificationscreen.dart';
import '../ui/dashboard/studymaterial/study_material_screen.dart';
import '../ui/dashboard/waller/withdrawal_request_screen.dart';
import '../ui/login/loginpage.dart';
import '../ui/onboard/onboard.dart';
import '../ui/onboard/onboardland.dart';
import '../ui/splash/SplashScreen.dart';
import '../ui/videorecorderscreen/VideoRecorderScreen.dart';
import 'CustomPageRoute.dart';

class Routes {
  static const home = "/";
  static const login = "login";
  static const signUpScreen = "signUpScreen";
  static const otp = "otp";
  static const splash = 'splash';
  static const dashboard = 'dashboard';
  static const onBoardingLand = 'onBoardingLand';
  static const onBoarding = 'onboarding';
  static const almanacScreen = 'almanacScreen';
  static const homeworkScreen = 'homeworkScreen';
  static const elg = 'elg';
  static const studyMaterialScreen = 'studyMaterialScreen';
  static const learningMaterials = 'learningMaterials';
  static const pentemindProgress = 'pentemindProgress';
  static const studentReport = 'studentReport';
  static const attendance = 'attendance';
  static const policy = 'policy';
  static const profile = 'profile';
  static const webview = 'webview';
  static const notificationScreen = 'notificationScreen';
  static const nonPurchaseScreen = 'nonPurchaseScreen';
  static const parentSupportDeskScreen = 'parentSupportDeskScreen';
  static const studentListScreen = 'StudentListScreen';
  static const phonePayScreen = 'phonePayScreen';
  static const videoRecorderScreen = 'videoRecorderScreen';
  static const kycScreen = 'kycScreen';
  static const withdrawalRequestScreen = 'withdrawalRequestScreen';
  static const myCoursesScreen = 'myCoursesScreen';

  static String currentRoute = splash;

  static Route<dynamic> onGenerateRouted(RouteSettings routeSettings) {
    currentRoute = routeSettings.name ?? "";
    debugPrint("Current route is : $currentRoute");

    switch (routeSettings.name) {
      case splash:
        return CupertinoPageRoute(builder: (context) => const SplashScreen());

      case dashboard:
        return CupertinoPageRoute(
            builder: (context) => const Dashboard(
                /*totalChild: "",
                  studentId: "",*/
                ));

      case onBoardingLand:
        return CustomPageRoute(page: const OnboardLand());
      case profile:
        return CustomPageRoute(page:  ProfilePage());

      case onBoarding:
        return CustomPageRoute(page: const Onboard());

      case login:
        return CustomPageRoute(page: const LoginPage());

      /*case phonePayScreen:
        return CustomPageRoute(page: const CheckoutPage());*/
      case videoRecorderScreen:
        return CustomPageRoute(page: VideoRecorderScreen());

      case withdrawalRequestScreen:
        return CustomPageRoute(page: WithdrawalRequestScreen());

      case studyMaterialScreen:
        return CustomPageRoute(
            page: const StudyMaterialScreen(
          courseId: "",
        ));
      case notificationScreen:
        return CustomPageRoute(page: const MainNotificationScreen());

      case nonPurchaseScreen:
        return CustomPageRoute(page: const NonPurchaseCoursesScreen());
      case myCoursesScreen:
        return CustomPageRoute(page:  MyCoursesScreen());
        case kycScreen:
        return CustomPageRoute(page: const KYCScreen());


      case webview:
        return CustomPageRoute(
            page: const WebView(
          type: "",
          url: "",
        ));

      default:
        return CustomPageRoute(page: const Scaffold());
    }
  }
}
