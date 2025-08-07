import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:lottie/lottie.dart';
import 'package:page_transition/page_transition.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';
import 'package:rainboweduzone/ui/dashboard/demovideos/demo_video_screen.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:share_plus/share_plus.dart';

import '../../../common/app_colors.dart';
import '../../../common/custom_text.dart';
import '../../../network/Apis.dart';
import '../../../network/Constants.dart';
import '../../../network/model/nonpurchasecourse/non_purchase_courses.dart';
import '../../../styles/design.dart';

class NonPurchaseCoursesScreen extends StatefulWidget {
  const NonPurchaseCoursesScreen({super.key});

  @override
  State<NonPurchaseCoursesScreen> createState() =>
      _NonPurchaseCoursesScreenState();
}

class _NonPurchaseCoursesScreenState extends State<NonPurchaseCoursesScreen> {
  bool loading = true;
  bool box = false;
  int dotIndex = 0;

  late ScrollController _scrollController;
  List<NonPurchaseCoursesList> coursesList = [];

  final RefreshController _refreshController =
      RefreshController(initialRefresh: false);

  @override
  void initState() {
    courseListApi();
    _scrollController = ScrollController(
      initialScrollOffset:
          _savedScrollPosition, // Initialize with saved position
    );
    super.initState();
  }

  void _onRefresh() async {
    // monitor network fetch
    await Future.delayed(Duration(milliseconds: 1000));
    // if failed,use refreshFailed()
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
    final response =
        await Apis.post(Constants.nonPurchaseCourseListUrl, map, context);
    var data = NonPurchaseCoursesModel.fromJson(response);
    if (data.status == true) {
      setState(() {
        loading = false;
        // Assuming response is a list of items
        coursesList = data.data!;
      });
    } else {
      loading = false;
      coursesList = data.data!;
      //DesignConfig.toast(data.status);
      // Handle error
    }
  }

  @override
  Widget build(BuildContext context) {
    //print"lengtjrwfw--->>" + box.toString());
    return Scaffold(
      backgroundColor: colorBg,
      appBar: DesignConfig.appBar(context, double.infinity, 'Courses'),
      body: SmartRefresher(
        controller: _refreshController,
        enablePullDown: true,
        enablePullUp: false,
        header: WaterDropHeader(),
        onRefresh: _onRefresh,
        onLoading: _onLoading,
        child: SingleChildScrollView(
          controller: _scrollController,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.only(left: 10, top: 10, right: 10),
                child: Column(
                  children: [
                    if (coursesList.isEmpty)
                      Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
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
                      )
                    else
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

/*  Widget courseList() {
    return loading
        ? Center(child: CircularProgressIndicator())
        : coursesList.isNotEmpty
            ? GridView.builder(
                itemCount: coursesList.length,
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2, // Number of columns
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
                            coursesList[index].courseAmount,
                            coursesList[index].courseId,
                            coursesList[index].courseName,
                          ),
                          type: PageTransitionType.rightToLeft,
                          duration: Duration(seconds: 1)));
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
                              coursesList[index].courseImage.toString(),
                              errorBuilder: (context, error, stackTrace) => Center(
                                  child: Image.network(
                                      "https://fastly.picsum.photos/id/20/3670/2462.jpg?hmac=CmQ0ln-k5ZqkdtLvVO23LjVAEabZQx2wOaT4pyeG10I")),
                              height: 100,
                              width: double.infinity,
                              fit: BoxFit.cover,
                            ),
                          ),
                          Container(
                            decoration: BoxDecoration(color: primaryColor),
                            padding: EdgeInsets.all(10),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                CustomText(
                                  text:
                                      coursesList[index].courseName.toString(),
                                  maxLine: 2,
                                  color: whiteColor,
                                  fontSize: 14.px,
                                  fontWeight: FontWeight.w500,
                                ),
                                const SizedBox(height: 4),
                                Row(
                                  children: [
                                    Icon(Icons.price_change_rounded,
                                        color: whiteColor, size: 18),
                                    const SizedBox(width: 4),
                                    CustomText(
                                      text:
                                          "₹ ${coursesList[index].courseAmount.toString()}/-",
                                      color: whiteColor,
                                      fontSize: 12.px,
                                      fontWeight: FontWeight.w400,
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 4),
                                Row(
                                  children: [
                                    Icon(Icons.timer,
                                        color: whiteColor, size: 18),
                                    const SizedBox(width: 4),
                                    CustomText(
                                      text: coursesList[index]
                                          .courseDuration
                                          .toString(),
                                      color: whiteColor,
                                      fontSize: 12.px,
                                      fontWeight: FontWeight.w400,
                                    ),
                                  ],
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
                  // demo videos
                  Navigator.of(context).push(PageTransition(
                      child: DemoVideoScreen(
                        coursesList[index].demoVideos,
                        coursesList[index].courseAmount,
                        coursesList[index].courseId,
                        coursesList[index].referral_code,
                        coursesList[index].courseName,
                      ),
                      type: PageTransitionType.rightToLeft,
                      duration: Duration(seconds: 1)));
                },
                child: Card(
                  margin: const EdgeInsets.only(bottom: 16),
                  color: primaryColor,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  elevation: 4,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      ClipRRect(
                        borderRadius:
                            const BorderRadius.all(Radius.circular(12)),
                        child: Image.network(
                          coursesList[index].courseImage.toString(),
                          errorBuilder: (context, error, stackTrace) => Center(
                              child: Image.network(
                                  "https://fastly.picsum.photos/id/20/3670/2462.jpg?hmac=CmQ0ln-k5ZqkdtLvVO23LjVAEabZQx2wOaT4pyeG10I")),
                          height: 150,
                          width: double.infinity,
                          fit: BoxFit.cover,
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(12),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                CustomText(
                                  text:
                                      coursesList[index].courseName.toString(),
                                  color: whiteColor,
                                  fontSize: 14.px,
                                  fontWeight: FontWeight.w500,
                                ),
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
                                                .courseDescription
                                                .toString(),
                                            coursesList[index]
                                                .referral_code
                                                .toString(),
                                            coursesList[index]
                                                .cashback_amount
                                                .toString(),
                                            coursesList[index]
                                                .courseAmount
                                                .toString(),
                                            coursesList[index].mrp.toString(),
                                          );
                                        },
                                        icon: Icon(Icons.share,
                                            color: whiteColor)),
                                    CustomText(
                                      text: "Share & Earn ",
                                      color: whiteColor,
                                      fontSize: 12.px,
                                      fontWeight: FontWeight.w400,
                                    ),
                                  ],
                                )
                              ],
                            ),
                            const SizedBox(height: 8),
                            Row(
                              children: [
                                const SizedBox(width: 4),
                                CustomText(
                                  text: "OFFER PRICE: ",
                                  color: whiteColor,
                                  fontSize: 14.px,
                                  fontWeight: FontWeight.w600,
                                ),
                                CustomText(
                                  text:
                                      "₹ ${coursesList[index].courseAmount.toString()}/-",
                                  color: whiteColor,
                                  fontSize: 14.px,
                                  fontWeight: FontWeight.w600,
                                ),
                                const SizedBox(width: 4),
                                CustomText(
                                  text: "PRICE: ",
                                  color: whiteColor,
                                  fontSize: 14.px,
                                  fontWeight: FontWeight.w600,
                                ),
                                CustomText(
                                  text: coursesList[index].mrp != null
                                      ? "₹ ${coursesList[index].mrp.toString()}/-"
                                      : "",
                                  color: whiteColor,
                                  fontSize: 14.px,
                                  linethrough: TextDecoration.lineThrough,
                                  lineThroughColor: whiteColor,
                                  fontWeight: FontWeight.w400,
                                ),
                              ],
                            ),
                            DesignConfig.space(h: 10),
                            Row(
                              children: [
                                Icon(Icons.timer, color: whiteColor),
                                const SizedBox(width: 4),
                                CustomText(
                                  text:
                                      "Duration: ${coursesList[index].courseDuration.toString()}",
                                  color: whiteColor,
                                  fontSize: 14.px,
                                  fontWeight: FontWeight.w600,
                                ),
                              ],
                            ),
                            CustomText(
                              text: coursesList[index]
                                  .courseDescription
                                  .toString(),
                              color: whiteColor,
                              fontSize: 12.px,
                              fontWeight: FontWeight.w400,
                            ),
                            Container(
                              padding: EdgeInsets.symmetric(
                                  horizontal: 10, vertical: 3),
                              decoration: BoxDecoration(
                                  color: whiteColor,
                                  borderRadius: BorderRadius.circular(15)),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  CustomText(
                                    text:
                                        "Referral code: ${coursesList[index].referral_code.toString()}",
                                    color: primaryColor,
                                    fontSize: 14.px,
                                    fontWeight: FontWeight.w800,
                                  ),
                                  DesignConfig.space(w: 5),
                                  IconButton(
                                      onPressed: () {
                                        Clipboard.setData(ClipboardData(
                                            text: coursesList[index]
                                                .referral_code
                                                .toString()));
                                      },
                                      icon: Icon(Icons.copy_all,
                                          color: primaryColor)),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              );
            });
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
🎁Now Get "₹$referralAmount/-" Cash back on UseReferral Code: $referralCode to purchase the course!

Don’t miss this chance to boost your career and confidence.Start learning today!
📲
Download
Now: $playStoreUrl E education india App"
""";

    Share.share(shareText);
  }
}
