import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:rainboweduzone/common/app_colors.dart';
import 'package:rainboweduzone/common/pdfviewer.dart';
import 'package:rainboweduzone/network/Apis.dart';
import 'package:rainboweduzone/network/Constants.dart';
import 'package:rainboweduzone/styles/design.dart';
import 'package:rainboweduzone/ui/pdfViewer/showpdfpage.dart';

class ResultScreen extends StatefulWidget {
  String? courseId;
  String? courseName;
  ResultScreen({super.key,this.courseId,this.courseName});



  @override
  State<ResultScreen> createState() => _ResultScreenState();
}

class _ResultScreenState extends State<ResultScreen> {
  List<Marksheets> examsList = [];


  @override
  void initState() {
    // TODO: implement initState
    examListApi();

    super.initState();
  }
  bool loading = true;

  void examListApi() async {
    Map<String, dynamic> map = {};
    final response =
    await Apis.get(Constants.courseMarksheets+"?course_id=${widget.courseId}", map, context);
    var data = TestRsult.fromJson(response);
    if (data.status == true) {
      setState(() {
        loading = false;
        // Assuming response is a list of items
        examsList = data.marksheets!;
      });
    } else {
      setState(() {
        loading = false;
      });
Fluttertoast.showToast(msg: "${data.message}");
      // Handle error
    }
  }


  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      backgroundColor: colorBg,
      appBar: DesignConfig.appBar(context, double.infinity, widget.courseName),
      body:
      loading ?
      Center(child: CircularProgressIndicator(),):
      ListView.builder(
        itemCount: examsList.length,
        itemBuilder: (context, index) => GestureDetector(
            onTap: (){
              // MainTestScreen
              if(examsList[index].url !=null){
                Navigator.push(context, MaterialPageRoute(builder: (context) =>PDFViewer(
                  url: examsList[index].url,
                  title: examsList[index].duration,
                ),));

              }

            },
            child: Card(child: ListTile(
    title: Text("${examsList[index].duration}"),
              leading: Icon(Icons.picture_as_pdf_outlined),
    )),

    )));
  }


}


class TestRsult {
  bool? status;
  String? message;
  int? marksheetsCount;
  List<Marksheets>? marksheets;

  TestRsult({this.status,this.message, this.marksheetsCount, this.marksheets});

  TestRsult.fromJson(Map<String, dynamic> json) {
    message = json['message'];
    status = json['status'];
    marksheetsCount = json['marksheets_count'];
    if (json['marksheets'] != null) {
      marksheets = <Marksheets>[];
      json['marksheets'].forEach((v) {
        marksheets!.add(new Marksheets.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    data['marksheets_count'] = this.marksheetsCount;
    if (this.marksheets != null) {
      data['marksheets'] = this.marksheets!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Marksheets {
  String? duration;
  String? url;

  Marksheets({this.duration, this.url});

  Marksheets.fromJson(Map<String, dynamic> json) {
    duration = json['duration'];
    url = json['url'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['duration'] = this.duration;
    data['url'] = this.url;
    return data;
  }
}
