import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:intl/intl.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

import '../../common/app_colors.dart';
import '../../common/custom_text.dart';
import '../ui/dashboard/dashboard.dart';

class DesignConfig {
  /// AppBar with back arrow
  static appBar(
    BuildContext context,
    double? width,
    String? text,
  ) {
    return AppBar(
      leadingWidth: 40,
      leading: InkWell(
          onTap: () {
            Navigator.pop(context);

          },
          child: Padding(
            padding: const EdgeInsets.only(left: 16),
            child: SvgPicture.asset(
              DesignConfig.setSvgPath('back_arrow'),
              width: 10,
              height: 30,
              color: whiteColor,
              //fit: BoxFit.scaleDown,
            ),
          )),
      backgroundColor: primaryColor,
      //shadowColor: Theme.of(context).colorScheme.onBackground,
      elevation: 0.5,
      centerTitle: Platform.isIOS ? true : false,
      title: CustomText(
          text: text!,
          // color: Theme.of(context).colorScheme.onSecondary,
          fontSize: 15.71.px,
          color: whiteColor,
          fontWeight: FontWeight.w500),
    );
  }

  static appBarwithoutback(
      BuildContext context,
      double? width,
      String? text,
      ) {
    return AppBar(
      leadingWidth: 40,
automaticallyImplyLeading: false,
      backgroundColor: primaryColor,
      //shadowColor: Theme.of(context).colorScheme.onBackground,
      elevation: 0.5,
      centerTitle: true,
      title: CustomText(
          text: text!,
          // color: Theme.of(context).colorScheme.onSecondary,
          fontSize: 15.71.px,
          color: whiteColor,
          fontWeight: FontWeight.w500),
    );
  }

  /// App bar
  static appBar2(
    BuildContext context,
    double? width,
    String? text,
  ) {
    return AppBar(
      leadingWidth: 40,
      iconTheme: IconThemeData(color: whiteColor),
      leading: InkWell(
          onTap: () {
            Navigator.pop(context);
          },
          child: Padding(
            padding: const EdgeInsets.only(left: 16),
            child: SvgPicture.asset(
              DesignConfig.setSvgPath('back_arrow'),
              width: 10,
              height: 30,
              color: whiteColor,
              //fit: BoxFit.scaleDown,
            ),
          )),
      backgroundColor: primaryColor,
      //shadowColor: Theme.of(context).colorScheme.onBackground,
      elevation: 0.5,
      centerTitle: Platform.isIOS ? true : false,
      title: CustomText(
          text: text!,
          // color: Theme.of(context).colorScheme.onSecondary,
          fontSize: 15.71.px,
          color: whiteColor,
          fontWeight: FontWeight.w500),
    );
  }
  /// App bar
  static appBar3(
      BuildContext context,
      double? width,
      String? text,
      ) {
    return AppBar(
      leadingWidth: 40,
      iconTheme: IconThemeData(color: whiteColor),
      leading: InkWell(
          onTap: () {
            Navigator.pop(context);
          },
          child: Padding(
            padding: const EdgeInsets.only(left: 16),
            child: SvgPicture.asset(
              DesignConfig.setSvgPath('back_arrow'),
              width: 10,
              height: 30,
              color: whiteColor,
              //fit: BoxFit.scaleDown,
            ),
          )),
      backgroundColor: primaryColor,
      //shadowColor: Theme.of(context).colorScheme.onBackground,
      elevation: 0.5,
      centerTitle: Platform.isIOS ? true : false,
      title: CustomText(
          text: text!,
          // color: Theme.of(context).colorScheme.onSecondary,
          fontSize: 15.71.px,
          color: whiteColor,
          fontWeight: FontWeight.w500),
    );
  }

  /// Fade animation

  static FadeTransition fadeAnimation(
      Animation<double> animation, Widget child) {
    return FadeTransition(
      opacity: animation,
      child: child,
    );
  }

  /// Visibility widget

  static Visibility visibility(bool visible, Widget child) {
    return Visibility(visible: visible, child: child);
  }

  /// rounded rectangle border
  static RoundedRectangleBorder setRounded(double radius) {
    return RoundedRectangleBorder(borderRadius: BorderRadius.circular(radius));
  }

  /// rounded container border

  static BorderRadius roundRadius(double radius) {
    return BorderRadius.circular(radius);
  }

  /// space

  static space({double? h, double? w}) {
    return SizedBox(
      height: h,
      width: w,
    );
  }

  /// set half rounded border

  static RoundedRectangleBorder setHalfRoundedBorder(
      Color borderColor,
      double radius1,
      double radius2,
      double radius3,
      double radius4,
      bool isSetSide) {
    return RoundedRectangleBorder(
        side: BorderSide(color: borderColor, width: isSetSide ? 1.0 : 0),
        borderRadius: BorderRadius.only(
            topLeft: Radius.circular(radius1),
            bottomLeft: Radius.circular(radius2),
            topRight: Radius.circular(radius3),
            bottomRight: Radius.circular(radius4)));
  }

  /// set svg images path
  static setSvgPath(String name) {
    return "assets/svg/$name.svg";
  }

  /// set png images path
  static setPngPath(String name) {
    return "assets/images/$name.png";
  }

  /// set lotties images path
  static setLottiePath(String name) {
    return "assets/images/json/$name.json";
  }

  static toast(var sms) {
    return Fluttertoast.showToast(
        msg: sms,
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.BOTTOM,
        timeInSecForIosWeb: 1,
        textColor: Colors.white,
        fontSize: 12.0);
  }

  static convertDateFormat(DateTime fromDate, var format) {
    final DateFormat formatter = DateFormat(format);
    
    final String formatted = formatter.format(fromDate);
    return formatted;
  }

  static showLoader(context) {
    showDialog(
      context: context,
      barrierDismissible: false, // Prevent closing
      builder: (BuildContext context) {
        return Dialog(
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                CircularProgressIndicator(),
                SizedBox(width: 20),
                Text("Loading..."),
              ],
            ),
          ),
        );
      },
    );
  }
  static hideLoader(context) {
    Navigator.pop(context); // Close the dialog
  }
}
