import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:lottie/lottie.dart';
import 'package:page_transition/page_transition.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';
import 'package:rainboweduzone/styles/design.dart';
import 'package:rainboweduzone/ui/dashboard/videoplayer/videoplayerscreen.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

import '../../../common/app_colors.dart';
import '../../../common/custom_text.dart';
import '../../../common/pdfviewer.dart';
import '../../../network/Apis.dart';
import '../../../network/Constants.dart';
import '../../../network/model/studymaterial/study_material.dart';

class StudyMaterialScreen extends StatefulWidget {
  final String courseId;

  const StudyMaterialScreen({super.key, required this.courseId});

  @override
  State<StudyMaterialScreen> createState() => _StudyMaterialScreenState();
}

class _StudyMaterialScreenState extends State<StudyMaterialScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  var isSelected = true;
  List<StudyMaterialList> getStudyMaterialList = [];

  List<StudyMaterialList> pdf = [];
  List<StudyMaterialList> video = [];

  bool loading = true;
  RefreshController _refreshController =
      RefreshController(initialRefresh: false);

  void _onRefresh() async {
    // monitor network fetch
    await Future.delayed(Duration(milliseconds: 1000));
    // if failed,use refreshFailed()
    getStudyMaterialApi();
    _refreshController.refreshCompleted();
  }

  ScrollController? _scrollController;

  void _onLoading() async {
    if (mounted) setState(() {});
    _refreshController.loadComplete();
  }

  void getStudyMaterialApi() async {
    Map<String, dynamic> map = {
      "course_id": widget.courseId.toString(),
    };

    // Convert to Map<String, String>
    Map<String, String> fields =
        map.map((key, value) => MapEntry(key, value.toString()));
    final response = await Apis.postWithToken(
        Constants.getStudyMaterialUrl, fields, context);
    //print("response====>" + response.toString());
    if (response != null) {
      setState(() {
        loading = false;
        var data = StudyMaterial.fromJson(response);
        getStudyMaterialList = data.data!;
        pdf =
              getStudyMaterialList.where((item) => item.type == "file").toList();
        video = getStudyMaterialList
            .where((item) => item.type == "youtube")
            .toList();
      });
    } else {
      // Handle error
      loading = false;
    }
  }

  static const platform = MethodChannel('secureScreen');


  @override
  void initState() {
    // getWhereApi();
    // _enableSecureScreen();
    _tabController = TabController(length: 2, vsync: this);
    _tabController.index = 0;
    _tabController.addListener(() {});
    getStudyMaterialApi();
    super.initState();
  }



  void dispose(){
    // _disableSecureScreen();
    super.dispose();
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar:
            DesignConfig.appBar2(context, double.infinity, "Study Material"),
        body: getTopContainer());
  }

  Widget getTopContainer() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 5),
      child: Column(
        children: [
          // give the tab bar a height [can change hheight to preferred height]
          Container(
            height: 45,
            decoration: BoxDecoration(
              color: whiteColor,
              borderRadius: BorderRadius.circular(
                10.0,
              ),
            ),
            child: TabBar(
              indicatorSize: TabBarIndicatorSize.tab,
              dividerColor: whiteColor,
              controller: _tabController,
              indicator: BoxDecoration(
                borderRadius: BorderRadius.circular(
                  10.0,
                ),
                color: isSelected ? primaryColor : whiteColor,
              ),
              labelColor: Colors.white,
              unselectedLabelColor: Colors.black,
              labelStyle:
                  TextStyle(fontSize: 14.px, fontWeight: FontWeight.w500),
              tabs: const [
                Tab(
                  text: 'PDF',
                ),
                Tab(
                  text: 'Video',
                ),
              ],
            ),
          ),
          // tab bar view here
          DesignConfig.space(h: 6),
          Expanded(
            child: TabBarView(
              // physics: NeverScrollableScrollPhysics(),
              controller: _tabController,
              children: [
                (loading)
                    ? Center(child: CircularProgressIndicator())
                    : SingleChildScrollView(
                        child: Column(
                        children: [
                          pdf.isEmpty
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
                              : artsyList(),
                        ],
                      )),
                (loading)
                    ? Center(child: CircularProgressIndicator())
                    : SingleChildScrollView(
                        child: Column(
                        children: [
                          video.isEmpty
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
                              : artsyListVide(),
                        ],
                      )),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget artsyList() {
    return SizedBox(
      child: ListView.builder(
        physics: NeverScrollableScrollPhysics(),
        controller: _scrollController,
        shrinkWrap: true,
        scrollDirection: Axis.vertical,
        itemCount: pdf.length,
        itemBuilder: (context, index1) {
          return Card(
            elevation: 5,
            color: whiteColor,
            child: Padding(
              padding: const EdgeInsets.all(10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Image.asset(
                    DesignConfig.setPngPath("video"),
                    height: 40,
                  ),
                  DesignConfig.space(w: 15),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        /*CustomText(
                          text:
                              "File Name: ${getStudyMaterialList[index1].file.toString()}",
                          color: blackColor,
                          fontSize: 14.px,
                          fontWeight: FontWeight.w500,
                        ),*/
                        DesignConfig.space(h: 5),
                        CustomText(
                          text: "Topic: ${pdf[index1].title.toString()}",
                          color: blackColor,
                          fontSize: 14.px,
                          fontWeight: FontWeight.w500,
                        ),
                        DesignConfig.space(h: 5),
                        CustomText(
                          text:
                              "Description: ${pdf[index1].description.toString()}",
                          color: blackColor,
                          fontSize: 12.px,
                          fontWeight: FontWeight.w400,
                        ),
                      ],
                    ),
                  ),
                  InkWell(
                      onTap: () {
                        if (pdf[index1].youtubeUrl != "") {
                          print("youtube url : ----->   " +
                              pdf[index1].youtubeUrl.toString());
                          Navigator.of(context).push(PageTransition(
                              child: VideoPlayerScreen(
                                url: pdf[index1].youtubeUrl.toString(),
                              ),
                              type: PageTransitionType.rightToLeft,
                              duration: Duration(seconds: 1)));
                        } else {
                          DesignConfig.toast("Url Not Found");
                        }
                      },
                      child: Visibility(
                        visible: pdf[index1].type == "youtube",
                        child: Icon(
                          Icons.play_circle_fill,
                          size: 30,
                        ),
                      )),
                  InkWell(
                      onTap: () {
                        if (pdf[index1].url != "") {
                          Navigator.of(context).push(PageTransition(
                              child: PdfViewerScreen(
                                  title: pdf[index1].title.toString(),
                                  type: pdf[index1].type.toString(),
                                  url: pdf[index1].url.toString()),
                              type: PageTransitionType.rightToLeft,
                              duration: Duration(seconds: 1)));
                        } else {
                          DesignConfig.toast("Url Not Found");
                        }
                      },
                      child: Visibility(
                        visible: pdf[index1].type == "file",
                        child: Icon(
                          Icons.picture_as_pdf,
                          size: 30,
                        ),
                      )),
                  /*InkWell(
                      onTap: () {
                        if (getStudyMaterialList[index1].url != "") {
                          Navigator.of(context).push(PageTransition(
                              child: Imageview(
                                  title: getStudyMaterialList[index1]
                                      .title
                                      .toString(),
                                  type: getStudyMaterialList[index1]
                                      .type
                                      .toString(),
                                  url: getStudyMaterialList[index1]
                                      .url
                                      .toString()),
                              type: PageTransitionType.rightToLeft,
                              duration: Duration(seconds: 1)));
                        } else {
                          DesignConfig.toast("Url Not Found");
                        }
                      },
                      child: Visibility(
                        visible: getStudyMaterialList[index1].url != "" &&
                            getStudyMaterialList[index1].type == "file",
                        child: Icon(
                          Icons.image,
                          size: 30,
                        ),
                      ))*/
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget artsyListVide() {
    return SizedBox(
      child: ListView.builder(
        physics: NeverScrollableScrollPhysics(),
        controller: _scrollController,
        shrinkWrap: true,
        scrollDirection: Axis.vertical,
        itemCount: video.length,
        itemBuilder: (context, index1) {
          return Card(
            elevation: 5,
            color: whiteColor,
            child: Padding(
              padding: const EdgeInsets.all(10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Image.asset(
                    DesignConfig.setPngPath("video"),
                    height: 40,
                  ),
                  DesignConfig.space(w: 15),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        /*CustomText(
                          text:
                              "File Name: ${getStudyMaterialList[index1].file.toString()}",
                          color: blackColor,
                          fontSize: 14.px,
                          fontWeight: FontWeight.w500,
                        ),*/
                        DesignConfig.space(h: 5),
                        CustomText(
                          text: "Topic: ${video[index1].title.toString()}",
                          color: blackColor,
                          fontSize: 14.px,
                          fontWeight: FontWeight.w500,
                        ),
                        DesignConfig.space(h: 5),
                        CustomText(
                          text:
                              "Description: ${video[index1].description.toString()}",
                          color: blackColor,
                          fontSize: 12.px,
                          fontWeight: FontWeight.w400,
                        ),
                      ],
                    ),
                  ),
                  InkWell(
                      onTap: () {
                        if (video[index1].youtubeUrl != "") {
                          print("youtube url : ----->   " +
                              video[index1].youtubeUrl.toString());
                          Navigator.of(context).push(PageTransition(
                              child: VideoPlayerScreen(
                                url: video[index1].youtubeUrl.toString(),
                              ),
                              type: PageTransitionType.rightToLeft,
                              duration: Duration(seconds: 1)));
                        } else {
                          DesignConfig.toast("Url Not Found");
                        }
                      },
                      child: Visibility(
                        visible: video[index1].type == "youtube",
                        child: Icon(
                          Icons.play_circle_fill,
                          size: 30,
                        ),
                      )),
                  InkWell(
                      onTap: () {
                        if (video[index1].url != "") {
                          Navigator.of(context).push(PageTransition(
                              child: PdfViewerScreen(
                                  title: video[index1].title.toString(),
                                  type: video[index1].type.toString(),
                                  url: video[index1].url.toString()),
                              type: PageTransitionType.rightToLeft,
                              duration: Duration(seconds: 1)));
                        } else {
                          DesignConfig.toast("Url Not Found");
                        }
                      },
                      child: Visibility(
                        visible: video[index1].type == "file",
                        child: Icon(
                          Icons.picture_as_pdf,
                          size: 30,
                        ),
                      )),
                  /*InkWell(
                      onTap: () {
                        if (getStudyMaterialList[index1].url != "") {
                          Navigator.of(context).push(PageTransition(
                              child: Imageview(
                                  title: getStudyMaterialList[index1]
                                      .title
                                      .toString(),
                                  type: getStudyMaterialList[index1]
                                      .type
                                      .toString(),
                                  url: getStudyMaterialList[index1]
                                      .url
                                      .toString()),
                              type: PageTransitionType.rightToLeft,
                              duration: Duration(seconds: 1)));
                        } else {
                          DesignConfig.toast("Url Not Found");
                        }
                      },
                      child: Visibility(
                        visible: getStudyMaterialList[index1].url != "" &&
                            getStudyMaterialList[index1].type == "file",
                        child: Icon(
                          Icons.image,
                          size: 30,
                        ),
                      ))*/
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget bottomSheetSelector() {
    return Container(
      height: 300.0,
      width: double.infinity,
      margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
      child: Column(
        children: [
          const Text(
            "HTML text For activity details",
            style: TextStyle(fontSize: 20.0),
          ),
        ],
      ),
    );
  }
}
