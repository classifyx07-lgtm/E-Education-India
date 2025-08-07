import 'package:cached_network_image/cached_network_image.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:in_app_update/in_app_update.dart';
import 'package:page_transition/page_transition.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';
import 'package:rainboweduzone/common/custom_text.dart';
import 'package:rainboweduzone/network/model/PayModel.dart';
import 'package:rainboweduzone/network/model/addstudentcourse/add_student_course_model.dart';
import 'package:rainboweduzone/ui/dashboard/my_courses/MyCoursesScreen.dart';
import 'package:razorpay_flutter/razorpay_flutter.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:share_plus/share_plus.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../common/app_colors.dart';
import '../../../common/prefmanager.dart';
import '../../../common/routes.dart';
import '../../../network/Apis.dart';
import '../../../network/Constants.dart';
import '../../../network/model/courses/courses_list.dart';
import '../../../network/model/getstudentmodel/GetStudentDataModel.dart';
import '../../../styles/design.dart';
import '../changepassword/changepassword.dart';
import '../demovideos/demo_video_screen.dart';
import '../privacypolicy/privacypolicy.dart';
import '../refundpolicy/refund_policy.dart';
import '../studymaterial/study_material_screen.dart';
import '../termsandconditions/termandcondition.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> with TickerProviderStateMixin {
  bool loading = true;
  bool box = false;
  var name = "";
  var email = "";
  var profileImage = "";
  int dotIndex = 0;
  GlobalKey<ScaffoldState> _scaffoldKey = new GlobalKey();
  List<String> offerBanner = [];

  AppUpdateInfo? _updateInfo;

  CarouselSliderController buttonCarouselController =
      CarouselSliderController();

  late ScrollController _scrollController;
  List<CoursesList> coursesList = [];

  final RefreshController _refreshController =
      RefreshController(initialRefresh: false);

  indexVal(int index, CarouselPageChangedReasona) {
    dotIndex = index;
    return dotIndex;
  }

  late Razorpay _razorpay;
  String? phoneNo = "";

  @override
  void initState() {
    checkForUpdate();
    PrefManager.getUserData().then((value) => {
      name = value.details!.name.toString(),
      email = value.details!.email.toString(),
      phoneNo = value.details!.mobile.toString()
    });
    getStudentDataApi();
    courseListApi();
    _scrollController = ScrollController(
      initialScrollOffset:
          _savedScrollPosition, // Initialize with saved position
    );

    _razorpay = Razorpay();

    _razorpay.on(Razorpay.EVENT_PAYMENT_SUCCESS, _handlePaymentSuccess);
    _razorpay.on(Razorpay.EVENT_PAYMENT_ERROR, _handlePaymentError);
    _razorpay.on(Razorpay.EVENT_EXTERNAL_WALLET, _handleExternalWallet);

    super.initState();
  }

  // Platform messages are asynchronous, so we initialize in an async method.
  Future<void> checkForUpdate() async {
    print("check app Update");
    try {
      AppUpdateInfo updateInfo = await InAppUpdate.checkForUpdate();
      setState(() {
        _updateInfo = updateInfo;
      });

      if (_updateInfo?.updateAvailability == UpdateAvailability.updateAvailable) {
        if (_updateInfo!.immediateUpdateAllowed) {
          // Start immediate update (blocking)
          InAppUpdate.performImmediateUpdate().catchError((e) {
            print("Immediate update failed: $e");
          });
        } else if (_updateInfo!.flexibleUpdateAllowed) {
          // Start flexible update (background)
          InAppUpdate.startFlexibleUpdate().then((_) {
            // Complete the update after download
            InAppUpdate.completeFlexibleUpdate();
          }).catchError((e) {
            print("Flexible update failed: $e");
          });
        }
      }
    } catch (e) {
      print("Check for update failed: $e");
    }
  }


  void showSnack(String text) {
    if (_scaffoldKey.currentContext != null) {
      ScaffoldMessenger.of(_scaffoldKey.currentContext!)
          .showSnackBar(SnackBar(content: Text(text)));
    }
  }

  void getStudentDataApi() async {
    Map<String, dynamic> map = {};
    Map<String, String> fields =
        map.map((key, value) => MapEntry(key, value.toString()));
    final response = await Apis.postWithToken(
        Constants.getStudentDetailsUrl, fields, context);
    var res = GetStudentDataModel.fromJson(response);
    if (res.status == true) {
      //await PrefManager.setUserDataLogin(res);
      setState(() {
        loading = false;
        profileImage = res.student!.profile.toString();
      });
    } else {
      setState(() {
        loading = false;
        //DesignConfig.toast("Som");
      });

      // Handle error
    }
  }

  void _onRefresh() async {
    // monitor network fetch
    await Future.delayed(const Duration(milliseconds: 1000));
    // if failed,use refreshFailed()
    getStudentDataApi();
    courseListApi();
    _refreshController.refreshCompleted();
  }

  double _savedScrollPosition = 0.0;

  void _onLoading() async {
    if (mounted) setState(() {});
    _refreshController.loadComplete();
  }

  void courseListApi() async {
    print("asddadasdsadasd_" + "Course list api hit");
    Map<String, dynamic> map = {};
    final response = await Apis.get(Constants.courseListUrl, map, context);
    var data = CoursesModel.fromJson(response);
    if (data.status == true) {
      setState(() {
        loading = false;
        // Assuming response is a list of items
        coursesList = data.data!;
      });
    } else {
      loading = false;
      // Handle error
    }
  }

  void shareCourse(String courseName, String courseDescription,
      String referralCode, String referralAmount, String amount, String mrp) {
    String playStoreUrl =
        "https://play.google.com/store/apps/details?id=in.india.eeducation"; // Replace with your app's Play Store link
    String shareText = """
    🌟 Unlock Your $courseName for Just ₹$amount/-! 🌟
    Want to speak English with confidence? E education india brings you an easy, effective, and affordable English Speaking Course for just ₹$amount/-! Actual Cost is ₹$mrp

✅ Learn from expert-designed Easy To Understand lessons 📚
✅ Improve your speaking, Fluency, pronunciations and vocabulary 🎯
✅ Perfect for students, Housewives, professionals, and beginners 🚀


Don’t miss this chance to boost your career and confidence.Start learning today!
📲
Download
Now: $playStoreUrl E education india App"
""";

    Share.share(shareText);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: colorBg,
      drawer: Drawer(
        backgroundColor: colorBg,
        child: ListView(
          padding: EdgeInsets.zero,
          children: <Widget>[
            DrawerHeader(
              decoration: const BoxDecoration(
                color: primaryColor,
              ),
              child: Column(
                children: [
                  CircleAvatar(
                    backgroundImage: NetworkImage(profileImage != null
                        ? profileImage
                        : "https://img.freepik.com/premium-photo/stylish-man-flat-vector-profile-picture-ai-generated_606187-310.jpg?semt=ais_hybrid"),
                    radius: 45,
                  ),
                  DesignConfig.space(h: 10),
                  Expanded(
                    child: CustomText(
                      text: name.isNotEmpty ? name.toString() : "",
                      color: whiteColor,
                      fontSize: 18.px,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
            ListTile(
              leading: const Icon(
                Icons.person,
                color: blackColor,
              ),
              title: CustomText(
                text: 'My Profile',
                color: blackColor,
                fontSize: 18.px,
                fontWeight: FontWeight.w400,
              ),
              onTap: () {
                Navigator.pop(context);
                Navigator.pushNamed(context, Routes.profile);
              },
            ),
            ListTile(
              leading: const Icon(
                Icons.book,
                color: blackColor,
              ),
              title: CustomText(
                text: 'Courses',
                color: blackColor,
                fontSize: 18.px,
                fontWeight: FontWeight.w400,
              ),
              onTap: () {
                Navigator.pop(context);
                Navigator.pushNamed(context, Routes.nonPurchaseScreen);
              },
            ),
            ListTile(
              leading: const Icon(
                Icons.book,
                color: blackColor,
              ),
              title: CustomText(
                text: 'My Courses',
                color: blackColor,
                fontSize: 18.px,
                fontWeight: FontWeight.w400,
              ),
              onTap: () {
                Navigator.pop(context);
                Navigator.pushNamed(context, Routes.myCoursesScreen);
              },
            ),
            // ListTile(
            //   leading: const Icon(
            //     Icons.book,
            //     color: blackColor,
            //   ),
            //   title: CustomText(
            //     text: 'Record Video',
            //     color: blackColor,
            //     fontSize: 18.px,
            //     fontWeight: FontWeight.w400,
            //   ),
            //   onTap: () {
            //     Navigator.pop(context);
            //     Navigator.pushNamed(context, Routes.videoRecorderScreen);
            //   },
            // ),
            // ListTile(
            //   leading: const Icon(
            //     Icons.comment_bank_outlined,
            //     color: blackColor,
            //   ),
            //   title: CustomText(
            //     text: 'KYC',
            //     color: blackColor,
            //     fontSize: 18.px,
            //     fontWeight: FontWeight.w400,
            //   ),
            //   onTap: () {
            //     Navigator.pop(context);
            //     Navigator.pushNamed(context, Routes.kycScreen);
            //   },
            // ),
            ListTile(
              leading: const Icon(
                Icons.policy,
                color: blackColor,
              ),
              title: CustomText(
                text: 'Privacy Policy',
                color: blackColor,
                fontSize: 18.px,
                fontWeight: FontWeight.w400,
              ),
              onTap: () {
                Navigator.pop(context);
                Navigator.of(context).push(PageTransition(
                    child: const PrivacyPolicyScreen(),
                    type: PageTransitionType.rightToLeft,
                    duration: Duration(seconds: 1)));
              },
            ),
            ListTile(
              leading: const Icon(
                Icons.policy,
                color: blackColor,
              ),
              title: CustomText(
                text: 'Terms & Conditions',
                color: blackColor,
                fontSize: 18.px,
                fontWeight: FontWeight.w400,
              ),
              onTap: () {
                Navigator.pop(context);
                Navigator.of(context).push(PageTransition(
                    child: const TermsAndConditionScreen(
                      type: "Terms And Conditions",
                      url: "https://rainboweduzone.com/terms",
                    ),
                    type: PageTransitionType.rightToLeft,
                    duration: Duration(seconds: 1)));
              },
            ),
            ListTile(
              leading: const Icon(
                Icons.policy,
                color: blackColor,
              ),
              title: CustomText(
                text: 'Refund Policy',
                color: blackColor,
                fontSize: 18.px,
                fontWeight: FontWeight.w400,
              ),
              onTap: () {
                Navigator.pop(context);
                Navigator.of(context).push(PageTransition(
                    child: const RefundPolicyScreen(
                      type: "Refund Policy",
                      url: "https://rainboweduzone.com/refund-policy",
                    ),
                    type: PageTransitionType.rightToLeft,
                    duration: Duration(seconds: 1)));
              },
            ),
            ListTile(
              leading: const Icon(
                Icons.password,
                color: blackColor,
              ),
              title: CustomText(
                text: 'Change Password',
                color: blackColor,
                fontSize: 18.px,
                fontWeight: FontWeight.w400,
              ),
              onTap: () {
                Navigator.pop(context);
                Navigator.of(context).push(PageTransition(
                    child: const ChangePassword(),
                    type: PageTransitionType.rightToLeft,
                    duration: Duration(seconds: 1)));
              },
            ),
            ListTile(
              leading: const Icon(
                Icons.logout,
                color: blackColor,
              ),
              title: CustomText(
                text: 'Logout',
                color: blackColor,
                fontSize: 18.px,
                fontWeight: FontWeight.w400,
              ),
              onTap: () {
                logoutFirebase();
                PrefManager.clearPrefs();
                Navigator.pushReplacementNamed(context, Routes.login);
              },
            ),
          ],
        ),
      ),
      appBar: AppBar(
        backgroundColor: primaryColor,
        iconTheme: const IconThemeData(color: whiteColor),
        title: Row(
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomText(
                  text: "Hi, $name",
                  // Set the title dynamically
                  color: whiteColor,
                  fontSize: 16.px,
                  fontWeight: FontWeight.w700,
                ),
                CustomText(
                  text: "Find your lessons today!",
                  // Set the title dynamically
                  color: whiteColor,
                  fontSize: 12.px,
                  fontWeight: FontWeight.w400,
                ),
              ],
            ),
            const Spacer(),
            InkWell(
                onTap: () {
                  Navigator.pushNamed(context, Routes.notificationScreen);
                },
                child: Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                      boxShadow: [
                        BoxShadow(
                            color: textLiteColor.withOpacity(0.3),
                            blurStyle: BlurStyle.outer,
                            blurRadius: 1)
                      ],
                      color: whiteColor,
                      borderRadius: BorderRadius.circular(10)),
                  child: Image.asset(
                    color: primaryColor,
                    DesignConfig.setPngPath('live_icon'),
                    width: 24,
                  ),
                )),
          ],
        ),
      ),
      body: loading
          ? const Center(child: CircularProgressIndicator())
          : SmartRefresher(
              controller: _refreshController,
              enablePullDown: true,
              enablePullUp: false,
              header: const WaterDropHeader(),
              onRefresh: _onRefresh,
              onLoading: _onLoading,
              child: SingleChildScrollView(
                controller: _scrollController,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding:
                          const EdgeInsets.only(left: 10, top: 10, right: 10),
                      child: Column(
                        children: [
                          Visibility(
                            child: offerBannerView(),
                            visible: false,
                          ),
                          courseList()
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
    );
  }

  Future<void> logoutFirebase() async {
    await FirebaseAuth.instance.signOut();
  }

  @override
  void dispose() {
    // Ensure that the scrollController is not null before disposing
    if (_scrollController != null) {
      _savedScrollPosition = _scrollController.offset;
      _scrollController.dispose();
    }
    super.dispose();
  }

  Widget offerBannerView() {
    return Column(
      children: [
        CarouselSlider(
          carouselController: buttonCarouselController,
          options: CarouselOptions(
            height: 180,
            aspectRatio: 16 / 9,
            viewportFraction: 1,
            initialPage: 0,
            enableInfiniteScroll: true,
            reverse: false,
            autoPlay: true,
            autoPlayInterval: const Duration(seconds: 5),
            autoPlayAnimationDuration: const Duration(milliseconds: 800),
            autoPlayCurve: Curves.fastOutSlowIn,
            enlargeCenterPage: true,
            enlargeFactor: 0.3,
            onPageChanged: (page, reason) {
              setState(() {
                indexVal(page, reason);
              });
            },
            scrollDirection: Axis.horizontal,
          ),
          items: [1, 2, 3]
              .map((item) => Container(
                  // margin: const EdgeInsets.symmetric(horizontal: 10),
                  decoration: BoxDecoration(
                    // color: primaryColor,
                    borderRadius: BorderRadius.circular(20),
                    // image: DecorationImage(image: NetworkImage(item.image.toString()),fit: BoxFit.fill)
                  ),
                  width: double.infinity,
                  child: Image.asset(DesignConfig.setPngPath("test_banner"),
                      fit: BoxFit
                          .cover) /*ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: CachedNetworkImage(
                  height: 50,
                  width: 50,
                  fit: BoxFit.fill,
                  imageUrl: item,
                  placeholder: (BuildContext context, String url) =>
                  const Center(
                    child: CircularProgressIndicator(),
                  ),
                ),
              )*/
                  ))
              .toList(),
        ),
      ],
    );
  }

  /*Widget courseList() {
    return coursesList.isNotEmpty
        ? GridView.builder(
            itemCount: coursesList.length,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 1, // Number of columns
              crossAxisSpacing: 8, // Spacing between columns
              mainAxisSpacing: 8, // Spacing between rows
              childAspectRatio: 0.75, // Aspect ratio of each grid item
            ),
            itemBuilder: (context, index) {
              return InkWell(
                onTap: () {
                  Navigator.of(context).push(PageTransition(
                      child: DemoVideoScreen(
                          coursesList[index].demoVideos,
                          coursesList[index].amount,
                          coursesList[index].id,
                          coursesList[index].courseName),
                      type: PageTransitionType.rightToLeft,
                      duration: const Duration(seconds: 1)));
                },
                child: Card(
                  color: primaryColor,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  elevation: 4,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      ClipRRect(
                        borderRadius: const BorderRadius.only(
                            topLeft: Radius.circular(12),
                            topRight: Radius.circular(12)),
                        child: Image.network(
                          coursesList[index].image.toString(),
                          errorBuilder: (context, error, stackTrace) => Center(
                              child: Image.network(
                                  height: 100,
                                  width: double.infinity,
                                  fit: BoxFit.cover,
                                  "https://fastly.picsum.photos/id/20/3670/2462.jpg?hmac=CmQ0ln-k5ZqkdtLvVO23LjVAEabZQx2wOaT4pyeG10I")),
                          height: 100,
                          width: double.infinity,
                          fit: BoxFit.cover,
                        ),
                      ),
                      Container(
                        decoration: const BoxDecoration(color: primaryColor),
                        padding: const EdgeInsets.all(10),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            CustomText(
                              text: coursesList[index].courseName.toString(),
                              maxLine: 2,
                              color: whiteColor,
                              fontSize: 14.px,
                              fontWeight: FontWeight.w500,
                            ),
                            const SizedBox(height: 4),
                            Row(
                              children: [
                                const Icon(Icons.price_change_rounded,
                                    color: whiteColor, size: 18),
                                const SizedBox(width: 4),
                                CustomText(
                                  text:
                                      "₹ ${coursesList[index].amount.toString()}/-",
                                  color: whiteColor,
                                  fontSize: 12.px,
                                  fontWeight: FontWeight.w500,
                                ),
                                const SizedBox(width: 4),
                                const Icon(Icons.timer,
                                    color: whiteColor, size: 18),
                                const SizedBox(width: 4),
                                CustomText(
                                  text: coursesList[index].duration.toString(),
                                  color: whiteColor,
                                  fontSize: 12.px,
                                  fontWeight: FontWeight.w500,
                                ),
                              ],
                            ),
                            const SizedBox(height: 4),
                            Row(
                              children: [],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          )
        : Center(
            child: Column(
              children: [
                Lottie.asset("assets/lottie/no_data_found.json",
                    height: 100, width: 100),
                CustomText(
                    text: "No Data Found",
                    fontSize: 12.px,
                    color: blackColor,
                    fontWeight: FontWeight.w400),
              ],
            ),
          );
  }*/
  Future<void> _shareVideo(String url) async {
    if (url != null) {
      String videoUrl = url; // Replace with actual URL
      await Share.share(videoUrl, subject: "Check out this video!");
    }
  }

  Widget courseList() {
    return loading
        ? Center(child: CircularProgressIndicator())
        : ListView.builder(
            itemCount: coursesList.length,
            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(),
            itemBuilder: (context, index) {
              return InkWell(
                onTap: () {
                  createOrderApi(coursesList[index].id,coursesList[index].amount);

                  // if (coursesList[index].is_subscribe == 0) {
                  //   Navigator.of(context).push(PageTransition(
                  //       child: DemoVideoScreen(
                  //           coursesList[index].demoVideos,
                  //           coursesList[index].amount,
                  //           coursesList[index].id,
                  //           coursesList[index].referral_code,
                  //           coursesList[index].courseName),
                  //       type: PageTransitionType.rightToLeft,
                  //       duration: Duration(seconds: 1)));
                  // } else {
                  //   Navigator.of(context).push(PageTransition(
                  //       child: StudyMaterialScreen(
                  //           courseId: coursesList[index].id.toString()),
                  //       type: PageTransitionType.rightToLeft,
                  //       duration: Duration(seconds: 1)));
                  // }
                },
                child:
                isloading == true  && coursesList[index] == index ?Container(
                    child: CircularProgressIndicator()):
                Card(
                  margin: const EdgeInsets.only(bottom: 10),
                  color: colorBg,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  elevation: 4,
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [

                  ClipRRect(
                  borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(12),
                    topRight: Radius.circular(12)),
                child: CachedNetworkImage(
                  imageUrl: coursesList[index].course_image.toString(),
                  height: 140,
                  width:  140,
                  fit: BoxFit.cover,
                  placeholder: (context, url) => Center(child: CircularProgressIndicator()),
                  errorWidget: (context, url, error) => Image.network(
                    "https://fastly.picsum.photos/id/20/3670/2462.jpg?hmac=CmQ0ln-k5ZqkdtLvVO23LjVAEabZQx2wOaT4pyeG10I",
                    height:  140,

                    width:  140,
                    fit: BoxFit.cover,
                  ),
                )),
                      Container(
                        decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.only(
                                bottomLeft: Radius.circular(10),
                                bottomRight: Radius.circular(10))),
                        child: Padding(
                          padding: const EdgeInsets.all(8),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                width: MediaQuery.of(context).size.width-210,
                                child: CustomText(
                                  text: coursesList[index]
                                      .courseName
                                      .toString(),
                                  color: primaryColor,
                                  maxLine: 2,
                                  fontSize: 16.px,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Column(
                                    children: [
                                      Row(
                                        crossAxisAlignment: CrossAxisAlignment.center,
                                          mainAxisAlignment: MainAxisAlignment.center,
                                        children: [
                                          CustomText(
                                            text: "Offer\nPrice:",
                                            color: primaryColor,
                                            fontSize: 12.px,
                                            fontWeight: FontWeight.w600,
                                          ),
                                          Column(
                                            children: [
                                              CustomText(
                                                text:
                                                " ₹ ${coursesList[index].amount.toString()}/-",
                                                color: colorGreen,
                                                fontSize: 14.px,
                                                fontWeight: FontWeight.w600,
                                              ),
                                              CustomText(
                                                text: coursesList[index].mrp != null
                                                    ? "₹ ${coursesList[index].mrp.toString()}/-"
                                                    : "1999/-",
                                                color: Colors.red,
                                                fontSize: 14.px,
                                                linethrough: TextDecoration.lineThrough,
                                                lineThroughColor: Colors.red,
                                                fontWeight: FontWeight.w400,
                                              ),
                                            ],

                                          ),

                                        ],
                                      ),

                                      Row(
                                        children: [
                                          Icon(Icons.timer, color: primaryColor),
                                          const SizedBox(width: 4),
                                          CustomText(
                                            text:
                                            "Duration: ${coursesList[index].duration.toString()}",
                                            color: primaryColor,
                                            fontSize: 14.px,
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ],
                                      ),
                                      // CustomText(
                                      //   text: coursesList[index].description.toString(),
                                      //   color: whiteColor,
                                      //   fontSize: 12.px,
                                      //   fontWeight: FontWeight.w400,
                                      // ),

                                    ],
                                  ),
SizedBox(width: 15,),
                                  Column(
                                    children: [
                                      IconButton.outlined(

                                          onPressed: () {
                                            //_shareVideo(coursesList[index].courseUrl);
                                            shareCourse(
                                                coursesList[index]
                                                    .courseName
                                                    .toString(),
                                                coursesList[index]
                                                    .description
                                                    .toString(),
                                                coursesList[index]
                                                    .referral_code
                                                    .toString(),
                                                coursesList[index]
                                                    .cashback_amount
                                                    .toString(),
                                                coursesList[index]
                                                    .amount
                                                    .toString(),
                                                coursesList[index]
                                                    .mrp
                                                    .toString());
                                          },
                                          icon: Icon(Icons.share,
                                              color: primaryColor,)),
                                      CustomText(
                                        text: "Share",
                                        color: primaryColor,
                                        fontSize: 10.px,
                                        fontWeight: FontWeight.w400,
                                      ),

                                      DesignConfig.space(h: 5),
                                      Container(
                                        padding: EdgeInsets.symmetric(
                                            horizontal: 12, vertical: 5),
                                        decoration: BoxDecoration(
                                            color: primaryColor,
                                            borderRadius: BorderRadius.circular(15)),
                                        child:

                                        Row(
                                          mainAxisAlignment: MainAxisAlignment.center,
                                          children: [
                                            GestureDetector(


                                              child: CustomText(
                                                text:
                                                "Enroll Now",
                                                // "${coursesList[index].referral_code.toString()}"
                                                // "",
                                                color: Colors.white,
                                                fontSize: 10.px,
                                                fontWeight: FontWeight.w600,
                                              ),
                                              onTap: (){
                                                createOrderApi(coursesList[index].id,coursesList[index].amount);
                                              },
                                            ),
                                            DesignConfig.space(w: 5),
                                            // IconButton(
                                            //     onPressed: () {
                                            //       Clipboard.setData(ClipboardData(
                                            //           text: coursesList[index]
                                            //               .referral_code
                                            //               .toString()));
                                            //     },
                                            //     icon: Icon(Icons.copy_all,
                                            //         color: primaryColor)),
                                          ],
                                        ),
                                      ),

                                    ],
                                  ),

                                ],
                              ),



                              // Visibility(
                              //   visible: coursesList[index].is_subscribe == 0,
                              //   child: Container(
                              //     padding: EdgeInsets.symmetric(
                              //         horizontal: 10, vertical: 15),
                              //     decoration: BoxDecoration(
                              //         color: whiteColor,
                              //         borderRadius: BorderRadius.circular(15)),
                              //     child: Row(
                              //       mainAxisAlignment: MainAxisAlignment.center,
                              //       children: [
                              //         CustomText(
                              //           text: "Watch Demo Videos",
                              //           color: primaryColor,
                              //           fontSize: 14.px,
                              //           fontWeight: FontWeight.w800,
                              //         ),
                              //         DesignConfig.space(w: 5),
                              //         Icon(Icons.videocam,
                              //             color: primaryColor),
                              //       ],
                              //     ),
                              //   ),
                              // ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            });
  }


  bool loadingEnroll = false;
  String? coursesId;
  String? amountNew;

  bool isloading = false;

  void createOrderApi(cid,amount) async {
    setState(() {
      isloading = true;
      coursesId = cid;
      amountNew = amount;
    });
    Map<String, dynamic> map = {
      "course_id": cid.toString(),
    };
    // Convert to Map<String, String>
    Map<String, String> fields =
    map.map((key, value) => MapEntry(key, value.toString()));
    final response = await Apis.postWithToken(
        Constants.razorpayCreateOrderUrl, fields, context);
    //print("response====>" + response.toString());
    var data = PayModelData.fromJson(response);
    if (response != null) {
      if (data.status == true) {
        setState(() {
          loadingEnroll = false;
          var razorPayKey = data.razorpay!.razorpayKey.toString();
          var orderId = data.orderId.toString();
          var amount = data.orderData!.amount.toString();
          _startPayment(razorPayKey, orderId, amount);
        });
      } else {
        setState(() {
          loadingEnroll = false;
          DesignConfig.toast(data.message.toString());
        });
      }
    } else {
      // Handle error
      setState(() {
        loadingEnroll = false;
        DesignConfig.toast(data.message.toString());
      });
    }
  }

  void _handlePaymentSuccess(PaymentSuccessResponse response) {
    addStudentCourseApi(1, response.paymentId.toString());

    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text("Payment Successful!")));
  }

  void _handlePaymentError(PaymentFailureResponse response) {
    print("Payment Error: ${response.message}");
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text("Payment Failed!")));
  }

  void _handleExternalWallet(ExternalWalletResponse response) {
    print("External Wallet Selected: ${response.walletName}");
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text("External Wallet Selected")));
  }

  void _startPayment(String razorPayKey, String orderId, String amount) {
    setState(() {
      isloading = false;
      amount = amount;
    });
    var options = {
      'key': razorPayKey, // Replace with Razorpay Key
      'amount': amount, // Amount in paise (50000 = ₹500)
      'name': 'E education india',
      'order_id': orderId,
      'description': 'Payment for Order ${orderId}',
      'currency': 'INR',
      'theme': {'color': '#FF5733'},
      'prefill': {'contact': phoneNo, 'email': email}
    };

    try {
      _razorpay.open(options);
    } catch (e) {
      print("Error: $e");
    }
  }

  void addStudentCourseApi(
      int status,
      String paymentId,
      ) async {
    var pref = await SharedPreferences.getInstance();
    loading = true;
    Map<String, dynamic> map = {
      "course_id": coursesId,
      "payment_id": paymentId,
      "payment_status": status,
      "amount": amountNew,
    };
    // Convert to Map<String, String>
    Map<String, String> fields =
    map.map((key, value) => MapEntry(key, value.toString()));
    final response = await Apis.postWithToken(
        Constants.addStudentCourseUrl, fields, context);
    //print"response====>" + response.toString());
    var res = AddStudentCourseModel.fromJson(response);
    if (res.status == true) {
      //await PrefManager.setUserDataLogin(res);
      loading = false;
      DesignConfig.toast(res.message.toString());
      Navigator.of(context).pushReplacement(PageTransition(
          child: MyCoursesScreen(),
          type: PageTransitionType.rightToLeft,
          duration: Duration(seconds: 1)));
    } else {
      loading = false;
      DesignConfig.toast(res.message.toString());
    }
  }


}
