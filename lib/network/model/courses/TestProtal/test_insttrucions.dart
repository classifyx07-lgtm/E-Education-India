import 'package:flutter/material.dart';
import 'package:rainboweduzone/common/app_colors.dart';
import 'package:rainboweduzone/network/model/courses/Models/myTestProtalModel.dart';
import 'package:rainboweduzone/network/model/courses/testportalScreen.dart';
import 'package:rainboweduzone/styles/design.dart';

class TestInstructionsPage extends StatefulWidget {
    List<String>? instructions;
     QuestionData? paper;
    TestInstructionsPage({this.instructions,required this.paper});

  @override
  State<TestInstructionsPage> createState() => _TestInstructionsPageState();
}

class _TestInstructionsPageState extends State<TestInstructionsPage> {
  bool isChecked = false;

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor: colorBg,
      appBar: DesignConfig.appBar(context, double.infinity, "Test Instructions"),

      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Please read the following instructions carefully before starting the test:",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
            ),
            SizedBox(height: 16),


            Container(
              padding: EdgeInsets.all(16),
              margin: EdgeInsets.symmetric(vertical: 10),
              decoration: BoxDecoration(
                color: Colors.white,
                border: Border.all(color: Colors.grey.shade300),
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(color: Colors.grey.shade300, blurRadius: 5, offset: Offset(0, 2))
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: widget.instructions!
                    .asMap()
                    .entries
                    .map(
                      (entry) => Padding(
                    padding: const EdgeInsets.symmetric(vertical: 6),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "${entry.key + 1}) ",
                          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                        ),
                        Expanded(
                          child: Text(
                            "${entry.value!}",
                            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                          ),
                        ),
                      ],
                    ),
                  ),
                )
                    .toList(),
              ),
            ),

            Spacer(),
            Row(
              children: [
                Checkbox(
                  value: isChecked,
                  onChanged: (value) {
                    setState(() {
                      isChecked = value!;
                    });
                  },
                ),
                Expanded(
                  child: Text.rich(
                    TextSpan(
                      text: "I confirm that I have read and understood all the above ",
                      style: TextStyle(fontSize: 15),
                      children: [
                        TextSpan(
                          text: "instructions.",
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                  ),
                )
              ],
            ),
            SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: isChecked
                    ? () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => TestPage(paper: widget.paper!)),
                  );
                }
                    : null,
                style: ElevatedButton.styleFrom(
                  padding: EdgeInsets.all(14),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                  backgroundColor: isChecked ? primaryColor : Colors.grey,
                ),
                child: Text(
                  "Start Exam Now",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white),
                ),
              ),
            ),
            SizedBox(height: 10),

            // SizedBox(
            //   width: double.infinity,
            //   child: ElevatedButton(
            //     style: ElevatedButton.styleFrom(
            //       backgroundColor: primaryColor,
            //       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
            //     ),
            //     onPressed: () {
            //
            //       Navigator.push(context, MaterialPageRoute(builder: (context) =>TestPage(paper: widget.paper)));
            //     },
            //     child: Padding(
            //       padding: const EdgeInsets.all(14.0),
            //       child: Text("Start Test",style: TextStyle(fontSize: 18,color: Colors.white),),
            //     ),
            //   ),
            // ),
            SizedBox(height: 20,)
          ],
        ),
      ),
    );
  }
}

// Dummy test page


