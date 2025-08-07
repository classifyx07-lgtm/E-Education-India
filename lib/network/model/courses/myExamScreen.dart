import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:intl/intl.dart';
import 'package:rainboweduzone/common/app_colors.dart';
import 'package:rainboweduzone/network/Apis.dart';
import 'package:rainboweduzone/network/Constants.dart';
import 'package:rainboweduzone/network/model/courses/Models/MyExamModel.dart';
import 'package:rainboweduzone/network/model/courses/Models/myTestProtalModel.dart';
import 'package:rainboweduzone/network/model/courses/TestProtal/test_insttrucions.dart';
import 'package:rainboweduzone/network/model/courses/testportalScreen.dart';
import 'package:rainboweduzone/network/model/mycourses/student_courses.dart';
import 'package:rainboweduzone/styles/design.dart';

class MyExamScreen extends StatefulWidget {
  String? courseId;
  String? courseName;
  MyExamScreen({super.key,this.courseId,this.courseName});


  @override
  State<MyExamScreen> createState() => _MyExamScreenState();
}

class _MyExamScreenState extends State<MyExamScreen> {
  List<PaperData> examsList = [];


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
    await Apis.get(Constants.examsList+"?course_id=${widget.courseId}", map, context);
    var data = MyExamModel.fromJson(response);
    if (data.status == true) {
      setState(() {
        loading = false;
        // Assuming response is a list of items
        examsList = data.data!;
      });
    } else {
      setState(() {
        loading = false;
      });

      // Handle error
    }
  }




  goTestScreen(id)async{
    showLoadingDialog(context); // Show loader


    Map<String, dynamic> map = {};
    final response =
    await Apis.get(Constants.renderPaper+"?course_id=${widget.courseId}&paper_id=$id", map, context);
    final response2 =
    await Apis.get(Constants.examInstruction, map, context);

    MyTestModel test = MyTestModel.fromJson(response);
    TestInstrucions testInstrucions = TestInstrucions.fromJson(response2);

    if (test.status == true) {
      Navigator.pop(context);
    if(testInstrucions.status ==true){
      Navigator.push(context, MaterialPageRoute(builder: (context) =>TestInstructionsPage(

        paper: test.data![0],
        instructions: testInstrucions.data,
      )));
    }else{
        // Navigator.push(context, MaterialPageRoute(builder: (context) =>TestPage(paper: test.data![0])));
      }

    } else {
      Navigator.pop(context);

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
              if(examsList[index].isSubmitted ==0){
                goTestScreen(examsList[index].paperId);
              }
              else{
                Fluttertoast.showToast(msg: "This Paper is already submitted..");
              }
            },
            child: TestPaperCard(examsList[index])),),

    );
  }
}


class TestPaperCard extends StatelessWidget {
  late PaperData paperData;
  TestPaperCard(this.paperData);

  @override
  Widget build(BuildContext context) {
    final formattedDate = DateFormat('dd MMM yyyy, hh:mm a')
        .format(DateTime.parse(paperData.schedule!));

    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Card(
        elevation: 5,
        color: paperData.isSubmitted! == 0? Colors.white:Colors.grey.withOpacity(0.5),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child: Padding(
          padding: const EdgeInsets.all(15),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                paperData.title!,
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 12),
              // buildRow("Course ID", paperData["course_id"]),
              // buildRow("Paper ID", paperData["paper_id"]),
              buildRow("Duration", "${paperData.duration??""} ${paperData.durationType??""}"),
              buildRow("Total Questions", paperData.totalQuestion??""),
              buildRow("Scheduled On", formattedDate),
              buildRow("Test Time", "${paperData.timer??""} minutes" ??""),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: TextStyle(fontWeight: FontWeight.w600)),
          Text(value),
        ],
      ),
    );
  }
}


void showLoadingDialog(BuildContext context) {
  showDialog(
    context: context,
    barrierDismissible: false, // user can't dismiss by tapping outside
    builder: (BuildContext context) {
      return Dialog(
        backgroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              CircularProgressIndicator(),
              SizedBox(width: 20),
              Text("Loading...", style: TextStyle(fontSize: 16)),
            ],
          ),
        ),
      );
    },
  );
}

class TestInstrucions {
  bool? status;
  List<String>? data;

  TestInstrucions({this.status, this.data});

  TestInstrucions.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    data = json['data'].cast<String>();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    data['data'] = this.data;
    return data;
  }
}


Widget RaisedButton({child, color, onPressed, shape, Color? textColor}) {
  return ElevatedButton(
    onPressed: onPressed,
    child: child,
    style: ElevatedButton.styleFrom(
      shape: shape != null
          ? shape
          : RoundedRectangleBorder(
        borderRadius: new BorderRadius.circular(20.0),
      ),
      backgroundColor: color,
    ),
  );
}

