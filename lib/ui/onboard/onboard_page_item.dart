import 'package:flutter/foundation.dart';

class OnboardPageItem {
  String lottieAsset;
  Duration? animationDuration;
  String text;
  String text1;
  String text2;

  OnboardPageItem(
      {required this.lottieAsset,
      required this.text,
      required this.text1,
      required this.text2,
         this.animationDuration});
}
