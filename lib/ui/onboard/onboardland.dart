import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

import '../../common/app_colors.dart';
import '../../common/custom_ui.dart';
import '../../common/routes.dart';
import '../../styles/design.dart';

class OnboardLand extends StatefulWidget {
  const OnboardLand({super.key});

  @override
  State<OnboardLand> createState() => _OnboardLandState();
}

class _OnboardLandState extends State<OnboardLand>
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
    return Scaffold(
      body: Stack(children: [
        SizedBox(
          height: double.infinity,
          width: double.infinity,
          child: Image.asset(
            DesignConfig.setPngPath("onboard_image"),
          ),
        ),
        Center(
          child: Column(mainAxisAlignment: MainAxisAlignment.center,

            crossAxisAlignment: CrossAxisAlignment.center,
            children: <Widget>[
              Image.asset(
                DesignConfig.setPngPath('onboard_bag'),
                height: MediaQuery.sizeOf(context).height * 0.5,
                width: MediaQuery.sizeOf(context).width * 10,
              ),
              RichText(
                textAlign: TextAlign.center,
                text: TextSpan(
                  text: 'Upgrade Your', // Default text
                  style: GoogleFonts.raleway(
                      color: blackColor,
                      fontWeight: FontWeight.w700,
                      fontSize: 24.49.px),
                  children: <TextSpan>[
                    TextSpan(
                      text: '\nCulinary Experience', // Text to be colored
                      style: GoogleFonts.raleway(
                          color: primaryColor,
                          fontWeight: FontWeight.w700,
                          fontSize: 24.49.px),
                    ),
                  ],
                ),
              ),
              DesignConfig.space(h: 20),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10),
                child: Text(
                    "Discover new flavors and enhance your culinary skills with expert guidance.",
                    textAlign: TextAlign.center,
                    style: GoogleFonts.raleway(
                        color: blackColor,
                        fontWeight: FontWeight.w400,
                        fontSize: 14)),
              ),
              DesignConfig.space(h: 20),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 20),
                child: CustomUi.primaryButton('Get Started', () {
                  Navigator.of(context).pushReplacementNamed(Routes.onBoarding);
                }, 10, primaryColor, whiteColor, 16.px, FontWeight.w600),
              )
            ],
          ),
        ),
      ]),
    );
  }
}
