import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

import '../../common/app_colors.dart';
import '../../styles/design.dart';
import 'onboard_page_item.dart';

class OnboardPage extends StatefulWidget {
  final OnboardPageItem? onboardPageItem;

  OnboardPage({this.onboardPageItem});

  @override
  _OnboardState createState() => _OnboardState();
}

class _OnboardState extends State<OnboardPage>
    with SingleTickerProviderStateMixin {
  AnimationController? _animationController;

  @override
  void initState() {
    _animationController = AnimationController(vsync: this);
    super.initState();
  }

  @override
  void dispose() {
    _animationController!.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;
    return Container(
      // padding:
      //     EdgeInsets.only(top: height * 0.15, left: 20, right: width * 0.10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: <Widget>[
          Image.asset(
            widget.onboardPageItem!.lottieAsset,
            //height: height * 0.3,
            //width: width,
          ),
          DesignConfig.space(h: 15),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 5),
            child: RichText(
              textAlign: TextAlign.center,
              text: TextSpan(
                text: widget.onboardPageItem!.text1, // Default text
                style: GoogleFonts.raleway(
                    color: blackColor,
                    fontWeight: FontWeight.w700,
                    fontSize: 24.49.px),
                children: <TextSpan>[
                  TextSpan(
                    text: widget.onboardPageItem!.text2, // Text to be colored
                    style: GoogleFonts.raleway(
                        color: primaryColor,
                        fontWeight: FontWeight.w700,
                        fontSize: 24.49.px),
                  ),
                ],
              ),
            ),
          ),
          /*Text(
            widget.onboardPageItem!.text1.toString(),
            textAlign: TextAlign.center,
            style: TextStyle(
                color: blackColor, fontWeight: FontWeight.w800, fontSize: 24),
          ),*/
          SizedBox(
            height: 10,
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 5),
            child: Text(widget.onboardPageItem!.text.toString(),
                textAlign: TextAlign.center,
                style: TextStyle(
                    color: blackColor,
                    fontWeight: FontWeight.w400,
                    fontSize: 16.px)),
          ),
        ],
      ),
    );
  }
}
