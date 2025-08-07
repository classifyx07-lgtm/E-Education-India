import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

import '../../common/app_colors.dart';
import '../../common/prefmanager.dart';
import '../../network/Constants.dart';
import '../../styles/design.dart';
import '../login/loginpage.dart';
import 'onboard_page.dart';
import 'onboard_page_item.dart';

class Onboard extends StatefulWidget {
  const Onboard({super.key});

  @override
  _OnboardState createState() => _OnboardState();
}

class _OnboardState extends State<Onboard> with SingleTickerProviderStateMixin {
  List<OnboardPageItem> onboardPageItems = [
    OnboardPageItem(
        lottieAsset: 'assets/images/o1.png',
        text1: 'Education',
        text2: ' Study\n& Work heard',
        text: "Education Study & Work are the keys to success"),
    OnboardPageItem(
      lottieAsset: 'assets/images/o2.png',
      text1: 'Knowledge is power',
      text2: '\npleasures & unique deals',
      text:
          'Empower yourself with knowledge and enjoy exclusive benefits and offers.',
      animationDuration: const Duration(milliseconds: 1100),
    ),
    OnboardPageItem(
      lottieAsset: 'assets/images/o3.png',
      text1: 'Be Active',
      text2: '\neducation is wealth',
      text: 'Education is the wealth that grows with knowledge.',
    ),
  ];

  PageController? _pageController;

  List<Widget> onboardItems = [];
  double _activeIndex = 0.0;
  bool onboardPage = false;
  AnimationController? _animationController;
  int _currentPage = 0;

  @override
  void initState() {
    PrefManager.saveBoolean(Constants.isOldUser, true);

    initializePages(); //initialize pages to be shown
    _pageController = PageController();
    _pageController!.addListener(() {
      _activeIndex = _pageController!.page!;
      // print("Active Index: $_activeIndex");
      /*if (_activeIndex! >= 0.5 && onboardPage == false) {
        setState(() {
          onboardPage = true;
        });
      } else if (_activeIndex! < 0.5) {
        setState(() {
          onboardPage = false;
        });
      }*/
      setState(() {
        _currentPage = _pageController!.page!.round();
      });
    });
    _animationController = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 1000))
      ..forward();
    super.initState();
  }

  initializePages() {
    //onboardItems.add(WelcomePage()); // welcome page
    onboardPageItems.forEach((onboardPageItem) {
      //adding onboard pages
      onboardItems.add(OnboardPage(
        onboardPageItem: onboardPageItem,
      ));
    });
  }

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;
    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: <Widget>[
          SvgPicture.asset(
            "assets/svg/onboard_bg.svg",
            fit: BoxFit.cover,
          ),
          /*Align(
            alignment: Alignment.topRight,
            child: InkWell(
              onTap: () {
                print("asddadadsad");
                Navigator.of(context).pushReplacementNamed(Routes.login);
              },
              child: Container(
                margin: const EdgeInsets.only(top: 50, right: 20),
                child: CustomText(
                    text: "Skip",
                    color: primaryColor,
                    fontSize: 16,
                    fontWeight: FontWeight.w600),
              ),
            ),
          ),*/
          Positioned.fill(
            child: PageView(
              controller: _pageController,
              children: onboardItems,
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 50),
            child: Align(
              alignment: Alignment.bottomCenter,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      GestureDetector(
                        onTap: () {
                          /*Navigator.push(context,
                              MaterialPageRoute(builder: (context) {
                            return const LoginPage();
                          }));*/
                          /*if (_activeIndex == onboardItems.length - 1) {
                            Navigator.push(context,
                                MaterialPageRoute(builder: (context) {
                              return const LoginPage();
                            }));
                          } else {

                          }*/
                          _pageController!.previousPage(
                            duration: const Duration(milliseconds: 300),
                            curve: Curves.easeIn,
                          );
                          // _activeIndex == onboardItems.length - 1
                        },
                        child: Visibility(
                          visible: _activeIndex > 0 && onboardItems.length > 0,
                          child: Container(
                              child: SvgPicture.asset(
                                DesignConfig.setSvgPath('button_back'),
                              ),
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(25),
                                  color: whiteColor)),
                        ),
                      ),
                      Center(
                        child: SmoothPageIndicator(
                          controller: _pageController!,
                          count: onboardItems.length,
                          effect: WormEffect(
                            dotWidth: width * 0.02,
                            dotHeight: width * 0.02,
                            dotColor: const Color(0xFFE0E0E0),
                            activeDotColor: primaryColor,
                          ),
                        ),
                      ),
                      GestureDetector(
                        onTap: () {
                          /*Navigator.push(context,
                              MaterialPageRoute(builder: (context) {
                            return const LoginPage();
                          }));*/
                          if (_activeIndex == onboardItems.length - 1) {
                            Navigator.pushReplacement(context,
                                MaterialPageRoute(builder: (context) {
                              return const LoginPage();
                            }));
                          } else {
                            _pageController!.nextPage(
                              duration: const Duration(milliseconds: 300),
                              curve: Curves.easeIn,
                            );
                          }
                        },
                        child: Container(
                            child: SvgPicture.asset(
                              DesignConfig.setSvgPath('button_front'),
                            ),
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(25),
                                color: whiteColor)),
                      ),
                    ],
                  )
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
