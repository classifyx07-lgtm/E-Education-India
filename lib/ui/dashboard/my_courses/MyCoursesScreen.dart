import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:lottie/lottie.dart';
import 'package:page_transition/page_transition.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';
import 'package:rainboweduzone/network/model/mycourses/mycoursesdetails.dart';
import 'package:rainboweduzone/styles/design.dart';
import 'package:rainboweduzone/ui/dashboard/studymaterial/study_material_screen.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:share_plus/share_plus.dart';

import '../../../common/app_colors.dart';
import '../../../common/custom_text.dart';
import '../../../network/Apis.dart';
import '../../../network/Constants.dart';
import '../../../network/model/mycourses/student_courses.dart';

class MyCoursesScreen extends StatefulWidget {
  bool? back;
   MyCoursesScreen({super.key,this.back = true});

  @override
  State<MyCoursesScreen> createState() => _MyCoursesScreenState();
}

class _MyCoursesScreenState extends State<MyCoursesScreen> {
  bool loading = true;
  bool box = false;
  int dotIndex = 0;
  List<String> offerBanner = [];

  List<StudentCoursesList> coursesList = [];

  final RefreshController _refreshController =
      RefreshController(initialRefresh: false);

  @override
  void initState() {
    courseListApi();
    super.initState();
  }

  void _onRefresh() async {
    // monitor network fetch
    await Future.delayed(Duration(milliseconds: 1000));
    // if failed,use refreshFailed()
    courseListApi();
    _refreshController.refreshCompleted();
  }

  void _onLoading() async {
    if (mounted) setState(() {});
    _refreshController.loadComplete();
  }

  void courseListApi() async {
    print("asddadasdsadasd_" + "Course list api hit");
    Map<String, dynamic> map = {};
    final response =
        await Apis.post(Constants.studentCourseListUrl, map, context);
    var data = StudentCourses.fromJson(response);
    if (data.status == true) {
      setState(() {
        loading = false;
        // Assuming response is a list of items
        coursesList = data.data!;
      });
    } else {
      setState(() {
        loading = false;
      });

      // Handle error
    }
  }

  @override
  Widget build(BuildContext context) {
    //print"lengtjrwfw--->>" + box.toString());
    return Scaffold(
      backgroundColor: colorBg,
      appBar:
      widget.back ==true?
      DesignConfig.appBar(context, double.infinity, "My Courses"):DesignConfig.appBarwithoutback(context, double.infinity, "My Courses"),
      body: SmartRefresher(
        controller: _refreshController,
        enablePullDown: true,
        enablePullUp: false,
        header: WaterDropHeader(),
        onRefresh: _onRefresh,
        onLoading: _onLoading,
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.only(left: 10, top: 10, right: 10),
                child: Column(
                  children: [courseList()],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget courseList() {
    return loading
        ? Center(child: CircularProgressIndicator())
        : coursesList.isNotEmpty
            ? ListView.builder(
                itemCount: coursesList.length,
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                itemBuilder: (context, index) {
                  return InkWell(
                      onTap: () {
                        // CoursesDetailsPage

                        Navigator.push(context, MaterialPageRoute(builder: (context) => CoursesDetailsPage(

                          courseId: coursesList[index].courseId.toString(),
                          courseName: coursesList[index].courseName.toString(),
                        ),));
                      },
                      child:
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
                                  imageUrl: coursesList[index].courseImage.toString(),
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
                                        fontSize: 14.px,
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
                                              children: [
                                                Icon(Icons.timer, color: primaryColor),
                                                const SizedBox(width: 4),
                                                CustomText(
                                                  text:
                                                  "Duration: ${coursesList[index].courseDuration.toString()}",
                                                  color: primaryColor,
                                                  fontSize: 12.px,
                                                  fontWeight: FontWeight.w600,
                                                ),
                                              ],
                                            ),
                                            CustomText(
                                              text:
                                              "Start on : ${coursesList[index].courseStartTime!.split(" ")[0]}",
                                              color: Colors.grey,
                                              fontSize: 12.px,
                                              fontWeight: FontWeight.w500,
                                            ),
                                              CustomText(
                          text:
                          "End on : ${coursesList[index].courseEndTime!.split(" ")[0]}",
                          color: Colors.grey,
                          fontSize: 12.px,
                          fontWeight: FontWeight.w500,
                        ),
                                            // Column(
                                            //   children: [
                                            //     Flexible(
                                            //       child: CustomText(
                                            //         text:
                                            //         "Start on\n${coursesList[index].courseStartTime.toString()}",
                                            //         color: Colors.grey,
                                            //         fontSize: 12.px,
                                            //         fontWeight: FontWeight.w500,
                                            //       ),
                                            //     ),
                                            //     Flexible(
                                            //       child: CustomText(
                                            //         text:
                                            //         "End on\n${coursesList[index].courseEndTime.toString()}",
                                            //         color: whiteColor,
                                            //         fontSize: 14.px,
                                            //         fontWeight: FontWeight.w500,
                                            //       ),
                                            //     ),
                                            //   ],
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

                                          ],
                                        ),

                                      ],
                                    ),




                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),




                      // Card(
                      //   margin: const EdgeInsets.only(bottom: 16),
                      //   color: colorBg,
                      //   shape: RoundedRectangleBorder(
                      //     borderRadius: BorderRadius.circular(12),
                      //   ),
                      //   elevation: 4,
                      //   child: Column(
                      //     crossAxisAlignment: CrossAxisAlignment.start,
                      //     children: [
                      //       ClipRRect(
                      //         borderRadius: const BorderRadius.only(
                      //             topLeft: Radius.circular(12),
                      //             topRight: Radius.circular(12)),
                      //         child: Image.network(
                      //           coursesList[index].courseImage.toString(),
                      //           errorBuilder: (context, error, stackTrace) =>
                      //               Center(
                      //                   child: Image.network(
                      //                       height: 100,
                      //                       width: double.infinity,
                      //                       fit: BoxFit.cover,
                      //                       "https://fastly.picsum.photos/id/20/3670/2462.jpg?hmac=CmQ0ln-k5ZqkdtLvVO23LjVAEabZQx2wOaT4pyeG10I")),
                      //           height: 150,
                      //           width: double.infinity,
                      //           fit: BoxFit.cover,
                      //         ),
                      //       ),
                      //       Container(
                      //         decoration: BoxDecoration(
                      //             color: primaryColor,
                      //             borderRadius: BorderRadius.only(
                      //                 bottomLeft: Radius.circular(10),
                      //                 bottomRight: Radius.circular(10))),
                      //         child: Padding(
                      //           padding: const EdgeInsets.all(12),
                      //           child: Column(
                      //             crossAxisAlignment: CrossAxisAlignment.start,
                      //             children: [
                      //               Row(
                      //                 mainAxisAlignment:
                      //                     MainAxisAlignment.spaceBetween,
                      //                 children: [
                      //                   Container(
                      //                     width: MediaQuery.of(context).size.width-140,
                      //
                      //                     child: CustomText(
                      //                       text: coursesList[index]
                      //                           .courseName
                      //                           .toString(),
                      //                       color: whiteColor,
                      //                     ),
                      //                   ),
                      //                   IconButton.outlined(
                      //                       onPressed: () {
                      //                         //_shareVideo(coursesList[index].courseUrl);
                      //                         shareCourse(
                      //                           coursesList[index].courseName.toString(),
                      //                           coursesList[index].courseDescription.toString(),
                      //                           coursesList[index].referral_code.toString(),
                      //                           coursesList[index].cashback_amount.toString(),
                      //                           coursesList[index].courseAmount.toString(),
                      //                           coursesList[index].mrp.toString(),
                      //                         );
                      //                       },
                      //                       icon: Icon(Icons.share,
                      //                           color: whiteColor))
                      //                 ],
                      //               ),
                      //               const SizedBox(height: 8),
                      //               Row(
                      //                 children: [
                      //                   Icon(Icons.price_change_rounded,
                      //                       color: whiteColor),
                      //                   const SizedBox(width: 4),
                      //                   CustomText(
                      //                     color: whiteColor,
                      //                     text:
                      //                         "Enrollment No:\n${coursesList[index].enrollmentNo.toString()}",
                      //                   ),
                      //                   const SizedBox(width: 16),
                      //                   Icon(Icons.timer, color: whiteColor),
                      //                   const SizedBox(width: 4),
                      //                   CustomText(
                      //                     color: whiteColor,
                      //                     text: coursesList[index]
                      //                         .courseDuration
                      //                         .toString(),
                      //                   ),
                      //                 ],
                      //               ),
                      //               const SizedBox(height: 5),
                      //               Container(
                      //                 height: 1,
                      //                 color: whiteColor,
                      //               ),
                      //               const SizedBox(height: 5),
                      //               Row(
                      //                 children: [
                      //                   Flexible(
                      //                     child: CustomText(
                      //                       text:
                      //                           "Start on\n${coursesList[index].courseStartTime.toString()}",
                      //                       color: whiteColor,
                      //                       fontSize: 14.px,
                      //                       fontWeight: FontWeight.w500,
                      //                     ),
                      //                   ),
                      //                   Flexible(
                      //                     child: CustomText(
                      //                       text:
                      //                           "End on\n${coursesList[index].courseEndTime.toString()}",
                      //                       color: whiteColor,
                      //                       fontSize: 14.px,
                      //                       fontWeight: FontWeight.w500,
                      //                     ),
                      //                   ),
                      //                 ],
                      //               ),
                      //               CustomText(
                      //                 text: coursesList[index]
                      //                     .courseDescription
                      //                     .toString(),
                      //                 color: whiteColor,
                      //                 fontSize: 12.px,
                      //                 fontWeight: FontWeight.w400,
                      //               ),
                      //             ],
                      //           ),
                      //         ),
                      //       ),
                      //     ],
                      //   ),
                      // )
                  );
                })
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
  }

  void shareCourse(String courseName, String courseDescription,
      String referralCode, String referralAmount, String amount,String mrp) {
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
