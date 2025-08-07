import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:page_transition/page_transition.dart';
import 'package:rainboweduzone/common/app_colors.dart';
import 'package:rainboweduzone/network/Apis.dart';
import 'package:rainboweduzone/network/Constants.dart';
import 'package:rainboweduzone/network/model/courses/myExamScreen.dart';
import 'package:rainboweduzone/network/model/mycourses/resultScreen.dart';
import 'package:rainboweduzone/styles/design.dart';
import 'package:rainboweduzone/ui/dashboard/studymaterial/study_material_screen.dart';
import 'package:rainboweduzone/ui/pdfViewer/showpdfpage.dart';

class CoursesDetailsPage extends StatefulWidget {
  String? courseId;
  String? courseName;
   CoursesDetailsPage({super.key,this.courseId,this.courseName});

  @override
  State<CoursesDetailsPage> createState() => _CoursesDetailsPageState();
}

class _CoursesDetailsPageState extends State<CoursesDetailsPage> {
  final List<_DashboardItem> items = [
    _DashboardItem("Study Material", "assets/study_material.png",),
    _DashboardItem("My Exam", "assets/my_exam.png"),
    _DashboardItem("Admission Slip", "assets/admission_slip.png"),
    _DashboardItem("ID Card", "assets/id_card.png"),
    _DashboardItem("Result", "assets/result.png"),
      _DashboardItem("Certificate", "assets/certificate.png"),
  ];
  bool isLoading = false;
  void examListApi() async {
    Map<String, dynamic> map = {};
    setState(() {
      isLoading = true;
    });
    final response =
    await Apis.get(Constants.courseIdCard+"?course_id=${widget.courseId}", map, context);
    var data = IDCard.fromJson(response);
    setState(() {
      isLoading = false;
    });
    if (data.status == true) {
        if(data.url != null){
          Navigator.push(context, MaterialPageRoute(builder: (context) =>PDFViewer(
            url: data.url,
            title: "Id Card",
          ),));

        }
      } else {
      Fluttertoast.showToast(msg: "${data.message}");
    }
  }

  bool isLoading2 = false;
  void admissionSlipApi() async {
    Map<String, dynamic> map = {};
    setState(() {
      isLoading2 = true;
    });
    final response =
    await Apis.get(Constants.admissionSlip+"?course_id=${widget.courseId}", map, context);
    var data = IDCard.fromJson(response);
    setState(() {
      isLoading2 = false;
    });
    if (data.status == true) {
      if(data.url != null){
        Navigator.push(context, MaterialPageRoute(builder: (context) =>PDFViewer(
          url: data.url,
          title: "Admission Slip",
        ),));

      }
    } else {
      Fluttertoast.showToast(msg: "${data.message}");
    }
  }

  // {"status":false,"message":"Marksheet not found.."}
  bool isLoading3 = false;
  void certificateApi() async {
    Map<String, dynamic> map = {};
    setState(() {
      isLoading3 = true;
    });
    final response =
    await Apis.get(Constants.certificate+"?course_id=${widget.courseId}", map, context);
    var data = IDCard.fromJson(response);
    setState(() {
      isLoading3 = false;
    });
    if (data.status == true) {
      if(data.url != null){
        Navigator.push(context, MaterialPageRoute(builder: (context) =>PDFViewer(
          url: data.url,
          title: "Certificate",
        ),));

      }
    } else {
      Fluttertoast.showToast(msg: "${data.message}");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: colorBg,
      appBar: DesignConfig.appBar(context, double.infinity, widget.courseName),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: GridView.builder(
          itemCount: items.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            mainAxisSpacing: 12,
            crossAxisSpacing: 12,
            childAspectRatio: 1,
          ),
          itemBuilder: (context, index) {
            return GestureDetector(
              onTap: (){
                if(items[index].title =="Study Material"){
                  Navigator.of(context).push(PageTransition(
                      child: StudyMaterialScreen(
                        courseId: widget.courseId!,
                      ),
                      type: PageTransitionType.rightToLeft,
                      duration: Duration(seconds: 1)));
                }
                else if(items[index].title =="My Exam"){
                Navigator.push(context, MaterialPageRoute(builder: (context) => MyExamScreen(

                courseId: widget.courseId,
                courseName: widget.courseName,
                ),));


                }
                else if(items[index].title =="Admission Slip"){
                  admissionSlipApi();
                }
                else if(items[index].title =="ID Card"){
                  examListApi();
                }
                else if(items[index].title =="Result"){

                  Navigator.push(context, MaterialPageRoute(builder: (context) => ResultScreen(


                    courseId: widget.courseId,
                    courseName: widget.courseName,
                  ),));


                }
                else if(items[index].title =="Certificate"){

                }

              },
              child: Card(

                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12)),
                elevation: 3,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    isLoading == true && items[index].title =="ID Card"  ?
                        Center(
                          child: CircularProgressIndicator(),
                        ):
                    isLoading2 == true && items[index].title =="Admission Slip"?
                    Center(
                      child: CircularProgressIndicator(),
                    ):
                    Image.asset(
                      items[index].imagePath,
                      height: 80,
                    ),
                    SizedBox(height: 10),
                    Text(
                      items[index].title,
                      style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
                    )
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

class _DashboardItem {
  final String title;
  final String imagePath;

  _DashboardItem(this.title, this.imagePath);
}


class IDCard {
  bool? status;
  String? message;
  String? url;

  IDCard({this.status,this.message, this.url});

  IDCard.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    url = json['url'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    data['url'] = this.url;
    return data;
  }
}
