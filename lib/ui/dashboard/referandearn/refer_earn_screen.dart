import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:share_plus/share_plus.dart';

import '../../../common/app_colors.dart';
import '../../../common/custom_text.dart';
import '../../../network/Apis.dart';
import '../../../network/Constants.dart';
import '../../../network/model/courses/courses_list.dart';
import '../../../styles/design.dart';

class ReferEarnScreen extends StatefulWidget {
  const ReferEarnScreen({super.key});

  @override
  State<ReferEarnScreen> createState() => _ReferEarnScreenState();
}

class _ReferEarnScreenState extends State<ReferEarnScreen> {
  bool loading = true;
  bool? status;
  List<CoursesList> coursesList = [];

  RefreshController _refreshController =
      RefreshController(initialRefresh: false);

  void _onRefresh() async {
    // monitor network fetch
    await Future.delayed(Duration(milliseconds: 1000));
    // if failed,use refreshFailed()
    courseListApi();
    _refreshController.refreshCompleted();
  }

  ScrollController? _scrollController;

  void _onLoading() async {
    if (mounted) setState(() {});
    _refreshController.loadComplete();
  }

  @override
  void initState() {
    courseListApi();
    super.initState();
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: colorBg,
        appBar: DesignConfig.appBarwithoutback(context, double.infinity, "Refer & Earn"),
        body: Scaffold(
            body: SmartRefresher(
          controller: _refreshController,
          enablePullDown: true,
          enablePullUp: false,
          header: const WaterDropHeader(),
          onRefresh: _onRefresh,
          onLoading: _onLoading,
          child: (loading)
              ? Center(child: CircularProgressIndicator())
              : SingleChildScrollView(
                  padding: const EdgeInsets.all(5),
                  child: Column(
                    children: [
                      coursesList.isEmpty || status == false
                          ? Center(
                              child: Column(
                                children: [
                                  Lottie.asset(
                                      "assets/lottie/no_data_found.json",
                                      height: 100,
                                      width: 100),
                                  CustomText(
                                      text: "No Data Found",
                                      fontSize: 12.px,
                                      color: blackColor,
                                      fontWeight: FontWeight.w400),
                                ],
                              ),
                            )
                          : referList(),
                    ],
                  )),
        )));
  }

  Widget referList() {
    return SizedBox(
      child: ListView.builder(
        physics: NeverScrollableScrollPhysics(),
        controller: _scrollController,
        shrinkWrap: true,
        scrollDirection: Axis.vertical,
        itemCount: coursesList.length,
        itemBuilder: (context, index1) {
          return Card(
            elevation: 5,
            color: whiteColor,
            child: Padding(
              padding: const EdgeInsets.all(10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Image.asset(
                    DesignConfig.setPngPath("refer_earn_image"),
                    height: 50,
                    width: 50,
                  ),
                  DesignConfig.space(w: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CustomText(
                          text: "Name: ${coursesList[index1].courseName}",
                          color: blackColor,
                          fontSize: 14.px,
                          fontWeight: FontWeight.w500,
                        ),
                        Row(
                          children: [
                          //   Expanded(
                          //     child: CustomText(
                          //       text:
                          //           "Amount: ₹${coursesList[index1].amount}/-",
                          //       color: blackColor,
                          //       fontSize: 12.px,
                          //       fontWeight: FontWeight.w500,
                          //     ),
                          //   ),
                            // Expanded(
                            //   child: CustomText(
                            //     text:
                            //         "Referral Amount: ₹${coursesList[index1].referralAmount}/-",
                            //     color: blackColor,
                            //     fontSize: 12.px,
                            //     fontWeight: FontWeight.w500,
                            //   ),
                            // ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  IconButton.outlined(
                      onPressed: () {
                        //_shareVideo(coursesList[index].courseUrl);
                        shareCourse(
                          coursesList[index1].courseName.toString(),
                          coursesList[index1].description.toString(),
                          coursesList[index1].referral_code.toString(),
                          coursesList[index1].referralAmount.toString(),
                          coursesList[index1].amount.toString(),
                          coursesList[index1].mrp.toString(),
                        );
                      },
                      icon: Icon(Icons.share, color: blackColor))
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  void shareCourse(String courseName, String courseDescription,
      String referralCode, String referralAmount, String amount,String mrp) {
    String playStoreUrl =
        "https://play.google.com/store/apps/details?id=in.india.eeducation"; // Replace with your app's Play Store link
    String shareText = """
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
}
