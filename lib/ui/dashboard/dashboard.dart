import 'package:flutter/material.dart';
import 'package:rainboweduzone/ui/dashboard/my_courses/MyCoursesScreen.dart';
import 'package:rainboweduzone/ui/dashboard/profile/profile.dart';
import 'package:rainboweduzone/ui/dashboard/quickcontack/quickcontact.dart';
import 'package:rainboweduzone/ui/dashboard/referandearn/refer_earn_screen.dart';
import 'package:rainboweduzone/ui/dashboard/waller/wallet_screen.dart';

import '../../common/app_colors.dart';
import '../../common/prefmanager.dart';
import 'custom_paint.dart';
import 'home/home.dart';
import 'model.dart';

class Dashboard extends StatefulWidget {
  const Dashboard({
    super.key,
  });

  @override
  State<Dashboard> createState() => _DashboardState();
}

class _DashboardState extends State<Dashboard> {
  int _currentIndex = 0;
  var studentId = "";
  bool loading = false;
  var profileImage = "";
  var name = "";
  var email = "";
  int selectBtn = 0;
  final List<Widget> _pages = <Widget>[
    Home(),
    // WalletScreen(),
    MyCoursesScreen(back: false,),
    ProfilePage(back: false,),
    ReferEarnScreen(),
    QuickContact()
  ];
  static const TextStyle bntText =
      TextStyle(color: whiteColor, fontWeight: FontWeight.w700, fontSize: 12);
  PageController _pageController = PageController();

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void onItemTapped(int index) {
    setState(() {
      _currentIndex = index;
    });
  }

  @override
  void initState() {
    _pageController = PageController(initialPage: 0);
    PrefManager.getUserData().then((value) => {
          name = value.details!.name.toString(),
          email = value.details!.email.toString(),
        });
    super.initState();
  }

  Future<bool> _onWillPop() async {
    if (selectBtn != 0) {
      setState(() {
        selectBtn = 0;
      });
      _pageController.jumpToPage(0);
      return false;
    } else {
      return true;
    }
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: _onWillPop,
      child: SafeArea(
        child: Scaffold(
          backgroundColor: colorBg,
          bottomNavigationBar: navigationBar(),
          body: Stack(
            children: [
              PageView(
                physics: const NeverScrollableScrollPhysics(),
                controller: _pageController,
                onPageChanged: (index) {
                  setState(() {
                    selectBtn = index;
                  });
                },
                children: _pages,
              ),
            ],
          ),
        ),
      ),
    );
  }

  AnimatedContainer navigationBar() {
    return AnimatedContainer(
      height: 70.0,
      duration: const Duration(milliseconds: 200),
      padding: const EdgeInsets.only(bottom: 2),
      margin: const EdgeInsets.only(bottom: 0, left: 10, right: 10),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [primaryColor, primaryColor]),
        borderRadius: BorderRadius.all(Radius.circular(30)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          for (int i = 0; i < navBtn.length; i++)
            Expanded(
              child: GestureDetector(
                onTap: () {
                  setState(() => selectBtn = i);
                  _pageController.jumpToPage(i);
                },
                child: iconBtn(i),
              ),
            ),
        ],
      ),
    );
  }

  SizedBox iconBtn(int i) {
    bool isActive = selectBtn == i ? true : false;
    var height = isActive ? 60.0 : 0.0;
    var width = isActive ? 50.0 : 0.0;
    return SizedBox(
      width: 75.0,
      child: Stack(
        children: [
          Align(
            alignment: Alignment.topCenter,
            child: AnimatedContainer(
              height: height,
              width: width,
              duration: const Duration(milliseconds: 500),
              child: isActive
                  ? CustomPaint(
                      painter: ButtonNotch(),
                    )
                  : const SizedBox(),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(10),
            child: Align(
              alignment: Alignment.center,
              child: Image.asset(
                navBtn[i].imagePath,
                //color: isActive ? whiteColor : whiteColor.withOpacity(0.5),
                //scale: 2,
                width: 23,
              ),
            ),
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              margin: EdgeInsets.only(bottom: 5),
              child: Text(
                navBtn[i].name,
                style: isActive
                    ? bntText.copyWith(color: whiteColor)
                    : bntText.copyWith(color: whiteColor.withOpacity(0.5)),
              ),
            ),
          ),
        ],
      ),
    );
  }

/* @override
  Widget build(BuildContext context) {
    return WillPopScope(
        onWillPop: _onWillPop,
        child: Scaffold(
          body: _widgetOptions[_currentIndex],
          bottomNavigationBar: SalomonBottomBar(
            curve: Curves.easeIn,
            currentIndex: _currentIndex,
            onTap: (i) => setState(() {
              _currentIndex = i;
            }),
            selectedItemColor: primaryColor,
            unselectedItemColor: Colors.grey,

            items: [
              SalomonBottomBarItem(
                icon: const Icon(Icons.home),
                title: const Text("Home"),
                */ /*selectedColor: TextColors.colorButton,
                unselectedColor: TextColors.greyColor*/ /*
              ),
              SalomonBottomBarItem(
                icon: const Icon(Icons.book),
                title: const Text("Courses"),
                */ /*selectedColor: TextColors.colorButton,
                unselectedColor: TextColors.greyColor*/ /*
              ),SalomonBottomBarItem(
                icon: const Icon(Icons.library_books),
                title: const Text("My Courses"),
                */ /*selectedColor: TextColors.colorButton,
                unselectedColor: TextColors.greyColor*/ /*
              ),
              SalomonBottomBarItem(
                icon: const Icon(Icons.wallet),
                title: const Text("Wallet"),
                */ /*selectedColor: TextColors.colorButton,
                unselectedColor: TextColors.greyColor*/ /*
              ),
              SalomonBottomBarItem(
                icon: const Icon(Icons.support),
                title: const Text("Help"),
                */ /*selectedColor: TextColors.colorButton,
                unselectedColor: TextColors.greyColor*/ /*
              ),
            ],
          ), // Display the selected screen
        ));
  }*/
}
