/*
import 'package:flutter/material.dart';
import 'package:rainboweduzone/network/model/getwhere/getwheremateriallist.dart';
import 'package:rainboweduzone/styles/design.dart';
import 'package:lottie/lottie.dart';
import 'package:page_transition/page_transition.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../common/Imageview.dart';
import '../../../common/app_colors.dart';
import '../../../common/custom_text.dart';
import '../../../common/pdfviewer.dart';
import '../../../network/Apis.dart';
import '../../../network/Constants.dart';
import '../../../network/model/getstudymaterial/study_material.dart';
import '../videoplayer/videoplayerscreen.dart';

class LearningMaterialsListScreen extends StatefulWidget {
  final String studentId;
  final String classId;

  const LearningMaterialsListScreen(
      {super.key, required this.studentId, required this.classId});

  @override
  State<LearningMaterialsListScreen> createState() =>
      _LearningMaterialsListScreenState();
}

class _LearningMaterialsListScreenState
    extends State<LearningMaterialsListScreen> {
  List<GetWhereStudyMaterial> getWhereStudyMaterialList = [];
  List<GetStudyMaterialModel> getStudyMaterialList = [];
  RefreshController _refreshController =
      RefreshController(initialRefresh: false);
  bool loading = true;

  void _onRefresh() async {
    // monitor network fetch
    await Future.delayed(Duration(milliseconds: 1000));
    // if failed,use refreshFailed()
    getStudyMaterialApi();
    _refreshController.refreshCompleted();
  }

  void _onLoading() async {
    if (mounted) setState(() {});
    _refreshController.loadComplete();
  }

  ScrollController? _scrollController;

  void getWhereApi() async {
    var pref = await SharedPreferences.getInstance();
    Map<String, dynamic> map = {
      "class_id": "",
      "student_id": widget.studentId.toString(),
      "loginid": pref.getString("loginId").toString(),
    };
    final response = await Apis.post(Constants.getWhereUrl, map, context);
    //print"response====>" + response.toString());
    if (response != null) {
      setState(() {
        loading = false;
        // Assuming response is a list of items
        getWhereStudyMaterialList = (response as List)
            .map((json) => GetWhereStudyMaterial.fromJson(json))
            .toList();
      });
    } else {
      // Handle error
      loading = false;
    }
  }

  void getStudyMaterialApi() async {
    Map<String, dynamic> map = {
      "class_id": widget.classId.toString(),
      "student_id": widget.studentId.toString(),
    };
    final response =
        await Apis.post(Constants.getStudyMaterialUrl, map, context);
    //print"response====>" + response.toString());
    if (response != null) {
      setState(() {
        loading = false;
        // Assuming response is a list of items
        getStudyMaterialList = (response as List)
            .map((json) => GetStudyMaterialModel.fromJson(json))
            .toList();
      });
    } else {
      // Handle error
      loading = false;
    }
  }

  @override
  void initState() {
    // getWhereApi();
    getStudyMaterialApi();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: DesignConfig.appBar2(
            context, double.infinity, "Learning Materials"),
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
                      getStudyMaterialList.isEmpty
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
                          : childrenList(),
                    ],
                  )),
        )));
  }

  Widget childrenList() {
    return SizedBox(
      child: ListView.builder(
        physics: NeverScrollableScrollPhysics(),
        controller: _scrollController,
        shrinkWrap: true,
        scrollDirection: Axis.vertical,
        itemCount: getStudyMaterialList.length,
        itemBuilder: (context, index1) {
          return Card(
            elevation: 5,
            color: whiteColor,
            child: Padding(
              padding: const EdgeInsets.all(10),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Image.asset(
                    DesignConfig.setPngPath("video"),
                    height: 40,
                  ),
                  DesignConfig.space(w: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CustomText(
                          text:
                              "Category: ${getStudyMaterialList[index1].CATE_NAME.toString()}",
                          color: blackColor,
                          fontSize: 14.px,
                          fontWeight: FontWeight.w500,
                        ),
                        DesignConfig.space(h: 5),
                        CustomText(
                          text:
                              "Topic: ${getStudyMaterialList[index1].sTUDTOPIC.toString()}",
                          color: blackColor,
                          fontSize: 14.px,
                          fontWeight: FontWeight.w500,
                        ),
                        DesignConfig.space(h: 5),
                        CustomText(
                          text:
                              "Description: ${getStudyMaterialList[index1].sTUDDESC.toString()}",
                          color: blackColor,
                          fontSize: 12.px,
                          fontWeight: FontWeight.w500,
                        ),
                      ],
                    ),
                  ),
                  InkWell(
                      onTap: () {
                        if (getStudyMaterialList[index1].sTUDVIDEOURL != "") {
                          Navigator.of(context).push(PageTransition(
                              child: VideoPlayerScreen(
                                url: getStudyMaterialList[index1]
                                    .sTUDVIDEOURL
                                    .toString(),
                              ),
                              type: PageTransitionType.rightToLeft,
                              duration: Duration(seconds: 1)));
                        } else {
                          DesignConfig.toast("Url Not Found");
                        }
                      },
                      child: Visibility(
                        visible:
                            getStudyMaterialList[index1].sTUDVIDEOURL != "",
                        child: Icon(
                          Icons.play_circle_fill,
                          size: 30,
                        ),
                      )),
                  DesignConfig.space(w: 5),
                  InkWell(
                      onTap: () {
                        if (getStudyMaterialList[index1].sTUDPDF != "") {
                          Navigator.of(context).push(PageTransition(
                              child: PdfViewerFromUrlScreen(
                                  title: getStudyMaterialList[index1]
                                      .sTUDPDF
                                      .toString(),
                                  type: getStudyMaterialList[index1]
                                      .STUD_DOC_TYPE
                                      .toString(),
                                  url: getStudyMaterialList[index1]
                                      .sTUDPDF
                                      .toString()),
                              type: PageTransitionType.rightToLeft,
                              duration: Duration(seconds: 1)));
                        } else {
                          DesignConfig.toast("Url Not Found");
                        }
                      },
                      child: Visibility(
                        visible: getStudyMaterialList[index1].sTUDPDF != "",
                        child: Icon(
                          Icons.picture_as_pdf,
                          size: 30,
                        ),
                      )),
                  DesignConfig.space(w: 5),
                  InkWell(
                      onTap: () {
                        if (getStudyMaterialList[index1].sTUDPDF != "") {
                          Navigator.of(context).push(PageTransition(
                              child: Imageview(
                                  title: getStudyMaterialList[index1]
                                      .sTUDPDF
                                      .toString(),
                                  type: getStudyMaterialList[index1]
                                      .STUD_DOC_TYPE
                                      .toString(),
                                  url: getStudyMaterialList[index1]
                                      .sTUDPDF
                                      .toString()),
                              type: PageTransitionType.rightToLeft,
                              duration: Duration(seconds: 1)));
                        } else {
                          DesignConfig.toast("Url Not Found");
                        }
                      },
                      child: Visibility(
                        visible: getStudyMaterialList[index1].sTUDPDF != "" &&
                            getStudyMaterialList[index1].STUD_DOC_TYPE == "1",
                        child: Icon(
                          Icons.image,
                          size: 30,
                        ),
                      ))
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
*/
