import 'dart:async';
import 'dart:convert';
import 'package:http/http.dart'as http;
import 'package:flutter/material.dart';
import 'package:page_transition/page_transition.dart';
import 'package:rainboweduzone/common/app_colors.dart';
import 'package:rainboweduzone/common/custom_text.dart';
import 'package:rainboweduzone/network/Constants.dart';
import 'package:rainboweduzone/network/UrlFactory.dart';
import 'package:rainboweduzone/network/model/courses/Models/myTestProtalModel.dart';
import 'package:rainboweduzone/ui/dashboard/dashboard.dart';

class TestPage extends StatefulWidget {
  final QuestionData paper;

  TestPage({required this.paper});

  @override
  _TestPageState createState() => _TestPageState();
}

class _TestPageState extends State<TestPage> {
  int currentIndex = 0;
  Map<String, int> selectedAnswers = {};

  final List<String> optionLabels = ['A', 'B', 'C', 'D'];
  late int remainingSeconds;
  Timer? countdownTimer;

  final Color attemptedColor = Colors.green;
  final Color answerLaterColor = Colors.orange;
  final Color notVisitedColor = Colors.white;
  final Color notAnsweredColor = Colors.red;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    remainingSeconds = int.parse(widget.paper.timer!) * 60;
    startTimer();
  }

  String formatTime(int seconds) {
    final minutes = seconds ~/ 60;
    final secs = seconds % 60;
    return "${minutes.toString().padLeft(2, '0')}:${secs.toString().padLeft(2, '0')}";
  }

  void startTimer() {
    countdownTimer = Timer.periodic(Duration(seconds: 1), (timer) {
      if (remainingSeconds <= 0) {
        timer.cancel();
        autioSubmit();
        // _onTimeOver();
      } else {
        setState(() {
          remainingSeconds--;
        });
      }
    });
  }

  List<int> visitedQuestions = [];

  Set<String> markedForLater = {};

  void onQuestionOpen(int index) {
    if (!visitedQuestions.contains(index)) {
      visitedQuestions.add(index);
    }
  }

  void onAnswerLater(int index) {
    if (!markedForLater.contains(index)) {
      markedForLater.add(index.toString());
    }
  }

  void onAnswerSelected(int index, int option) {
    selectedAnswers[index.toString()] = option;
  }

  autioSubmit()async{
    List<String> allQuestionIds = [];
    for(var b in widget.paper.questions!){
      allQuestionIds.add(b.id!);
    }
    print(allQuestionIds);
    for (var id in allQuestionIds) {
      String key = id.toString();
      if (!selectedAnswers.containsKey(key)) {
        selectedAnswers[key] = 0;
      }
    }
    print(widget.paper.paperId);
    final url = Uri.parse(
        UrlFactory.getBaseUrl()+Constants.submitPaper
    );
    final Map data = {
      "paper_id": int.parse(widget.paper.paperId!),
      "questions": selectedAnswers
    };

    print(jsonEncode(data));
    print(UrlFactory.getDefaultHeadersToken());

    final response = await http.post(
      url,
      headers: await UrlFactory.getDefaultHeadersToken(),
      body: jsonEncode(data),
    );

    print("Request Body ==> ${jsonEncode(data)}");

    if (response.statusCode == 200) {
      print("Response Body ==> ${response.body}");
      Navigator.of(context).pushReplacement(PageTransition(
          child: Dashboard(),
          type: PageTransitionType.rightToLeft,
          duration: Duration(seconds: 1)));
    } else {
      print("Error: ${response.statusCode}, ${response.body}");
    }

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Test Submitted!')),
    );
  }

   showSubmitSummaryDialog(BuildContext context) {
    int total = widget.paper.questions!.length;
    int answered = selectedAnswers.length;
    int answerLater = markedForLater.length;
    int notVisited = total - visitedQuestions.length;
    int notAttempted = visitedQuestions.length - answered - answerLater;
    print(widget.paper.questions!);

    showDialog(
      context: context,
      builder: (context) => Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                "EXAM SUMMARY",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
              ),
              SizedBox(height: 10),
              Text(
                "Your Answer have been saved successfully please take few moments to review this summary",
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 14),
              ),
              SizedBox(height: 20),
              _buildSummaryRow("No. of Questions", total),
              _buildSummaryRow("Answered", answered),
              _buildSummaryRow("Not Visited", notVisited),
              _buildSummaryRow("Not Attempted", notAttempted),
              _buildSummaryRow("Answer Later", answerLater),
              SizedBox(height: 20),
              ElevatedButton(
                onPressed: () async{
                 autioSubmit();
                },
                child: Text("Go to DashBoard"),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                  padding: EdgeInsets.symmetric(horizontal: 32, vertical: 14),
                  textStyle: TextStyle(fontWeight: FontWeight.bold),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSummaryRow(String title, int value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title, style: TextStyle(fontSize: 16)),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 6),
            decoration: BoxDecoration(
              color: Colors.grey.shade200,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text("$value", style: TextStyle(fontSize: 16)),
          ),
        ],
      ),
    );
  }


  bool showOverview = false;

  @override
  Widget build(BuildContext context) {
    final question = widget.paper.questions![currentIndex];
    return WillPopScope(
      onWillPop: ()=>
       showSubmitSummaryDialog(context),

      child:
    Scaffold(
        backgroundColor: colorBg,
        appBar: PreferredSize(
          preferredSize: Size.fromHeight(50.0),
          child: AppBar(
            leadingWidth: 40,
            backgroundColor: primaryColor,
            elevation: 0.5,
            centerTitle: true,
            title: CustomText(
                text: widget.paper.title!,
                fontSize: 16,
                color: whiteColor,
                fontWeight: FontWeight.w500),
            actions: [
              Padding(
                padding: const EdgeInsets.only(right: 10),
                child: Row(
                  children: [
                    Text(
                      "⏱ ${formatTime(remainingSeconds)}",
                      style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.white),
                    ),
                    IconButton(
                      onPressed: () {
                        setState(() {
                          showOverview = !showOverview;
                        });
                      },
                      icon: Icon(
                          showOverview ==false?Icons.menu_open_outlined:
                          Icons.close, color: Colors.white),
                    )
                  ],
                ),
              )
            ],
          ),
        ),
        body: Stack(
          children: [

            Padding(
              padding: const EdgeInsets.all(16),
              child: GestureDetector(
                onTap: () {
                  setState(() {
                    showOverview = !showOverview;
                  });
                },
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: double.infinity,
                      color: Color(0xFFE0DFDF),
                      padding: EdgeInsets.symmetric(vertical: 10, horizontal: 16),
                      child: Row(
                        children: [
                          Icon(Icons.pan_tool_alt_rounded, size: 20),
                          SizedBox(width: 10),
                          Text(
                            "View Questions Overview",
                            style: TextStyle(fontWeight: FontWeight.w600),
                          ),
                          Spacer(),
                          InkWell(
                            onTap: () {
                              setState(() {
                                showOverview = !showOverview;
                              });
                            },
                            child: Icon(Icons.arrow_back_ios_new_rounded, size: 20),
                          ),
                        ],
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 8),
                      child: Text(
                        'Q.${currentIndex + 1}/${widget.paper.totalQuestion}',
                        style: TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.bold,
                            color: Colors.green),
                      ),
                    ),
                    Text(
                      '${question.question}',
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                    SizedBox(height: 16),

                    ...question.options!.asMap().entries.map((entry) {
                      final index = entry.key;
                      final option = entry.value;

                      // Ensure default is 0 if not set
                      final selected = selectedAnswers[question.id!] ?? 0;

                      return InkWell(
                        onTap: () {
                          setState(() {
                            selectedAnswers[question.id!] = int.parse(option.id!);
                          });
                        },
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Text(
                              '${optionLabels[index]}.',
                              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                            ),
                            Radio<int>(
                              value: int.parse(option.id!),
                              groupValue: selected,
                              onChanged: (value) {
                                setState(() {
                                  selectedAnswers[question.id!] = value!;
                                });
                              },
                            ),
                            Expanded(
                              child: Text(
                                option.optionText!,
                                style: TextStyle(fontSize: 16),
                              ),
                            ),
                          ],
                        ),
                      );
                    }).toList(),

                    // If you want to display "no option selected"
                    // if ((selectedAnswers[question.id!] ?? 0) == 0)
                    //   Padding(
                    //     padding: const EdgeInsets.only(top: 8),
                    //     child: Text(
                    //       'No option selected',
                    //       style: TextStyle(color: Colors.red),
                    //     ),
                    //   ),
                  ],
                ),
              ),
            ),

            // Padding(
            //   padding: const EdgeInsets.all(16),
            //   child: GestureDetector(
            //     onTap: () {
            //       setState(() {
            //         showOverview = !showOverview;
            //       });
            //     },
            //     child: Column(
            //       crossAxisAlignment: CrossAxisAlignment.start,
            //       children: [
            //         Container(
            //           width: double.infinity,
            //           color: Color(0xFFE0DFDF),
            //           padding:
            //               EdgeInsets.symmetric(vertical: 10, horizontal: 16),
            //           child: Row(
            //             children: [
            //               Icon(Icons.pan_tool_alt_rounded, size: 20),
            //               SizedBox(width: 10),
            //               Text(
            //                 "View Questions Overview",
            //                 style: TextStyle(fontWeight: FontWeight.w600),
            //               ),
            //               Spacer(),
            //               InkWell(
            //                 onTap: () {
            //                   // Navigator.pop(context); // or show a drawer/modal
            //                   setState(() {
            //                     showOverview = !showOverview;
            //                   });
            //                 },
            //                 child: Icon(Icons.arrow_back_ios_new_rounded,
            //                     size: 20),
            //               ),
            //             ],
            //           ),
            //         ),
            //         Padding(
            //           padding: const EdgeInsets.symmetric(vertical: 8),
            //           child: Text(
            //             'Q.${currentIndex + 1}/${widget.paper.totalQuestion}',
            //             style: TextStyle(
            //                 fontSize: 17,
            //                 fontWeight: FontWeight.bold,
            //                 color: Colors.green),
            //           ),
            //         ),
            //         Text(
            //           '${question.question}',
            //           style:
            //               TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            //         ),
            //         SizedBox(height: 16),
            //         ...question.options!.asMap().entries.map((entry) {
            //           final index = entry.key;
            //           final option = entry.value;
            //           final selected = selectedAnswers[question.id!] ?? 0;
            //
            //           return InkWell(
            //             onTap: () {
            //               setState(() {
            //                 selectedAnswers[question.id!] = int.parse(option.id!);
            //               });
            //             },
            //             child: Row(
            //               crossAxisAlignment: CrossAxisAlignment.center,
            //               children: [
            //                 Text(
            //                   '${optionLabels[index]}.',
            //                   style: TextStyle(
            //                       fontSize: 16, fontWeight: FontWeight.bold),
            //                 ),
            //                 Radio<int>(
            //                   value: selected,
            //                   groupValue: selectedAnswers[question.id!],
            //                   onChanged: (value) {
            //                     setState(() {
            //                       selectedAnswers[question.id.toString()] = value!;
            //                     });
            //                   },
            //                 ),
            //                 Expanded(
            //                   child: Text(
            //                     option.optionText!,
            //                     style: TextStyle(fontSize: 16),
            //                   ),
            //                 ),
            //               ],
            //             ),
            //           );
            //         }).toList(),
            //         // Row(
            //         //   children: [
            //         //     Expanded(
            //         //       child: ElevatedButton(
            //         //         onPressed: currentIndex <
            //         //                 widget.paper.questions!.length - 1
            //         //             ? () {
            //         //                 setState(() {
            //         //                   markedForLater.add(widget
            //         //                       .paper.questions![currentIndex].id!);
            //         //
            //         //                   currentIndex++;
            //         //                 });
            //         //               }
            //         //             : () {
            //         //                 showSubmitSummaryDialog(context);
            //         //                 // showSubmitDialog(context);
            //         //               },
            //         //         style: ElevatedButton.styleFrom(
            //         //           backgroundColor: Colors.orange,
            //         //           shape: RoundedRectangleBorder(
            //         //             borderRadius: BorderRadius.circular(10),
            //         //           ),
            //         //         ),
            //         //         child: Text(
            //         //           'Answer Later',
            //         //           style: TextStyle(color: Colors.white),
            //         //         ),
            //         //       ),
            //         //     ),
            //         //     SizedBox(width: 10),
            //         //     Expanded(
            //         //       child: ElevatedButton(
            //         //         onPressed: () {
            //         //           // Clear selected answer
            //         //           setState(() {
            //         //             selectedAnswers.remove(
            //         //                 widget.paper.questions![currentIndex].id!);
            //         //             markedForLater.remove(
            //         //                 widget.paper.questions![currentIndex].id!);
            //         //           });
            //         //         },
            //         //         style: ElevatedButton.styleFrom(
            //         //           backgroundColor: Colors.grey,
            //         //           shape: RoundedRectangleBorder(
            //         //             borderRadius: BorderRadius.circular(10),
            //         //           ),
            //         //         ),
            //         //         child: Text(
            //         //           'Clear Response',
            //         //           style: TextStyle(color: Colors.white),
            //         //         ),
            //         //       ),
            //         //     ),
            //         //   ],
            //         // ),
            //
            //       ],
            //     ),
            //   ),
            //
            // ),

            // 🟡 Overlay Right Panel
            if (showOverview)
              Positioned(
                top: 0,
                right: 0,
                bottom: 0,
                child: GestureDetector(
                  onTap: () {
                    setState(() {
                      showOverview = !showOverview;
                    });
                  },
                  child: Container(
                    width: MediaQuery.of(context).size.width * 0.75,
                    color: Colors.white,
                    child: Column(
                      children: [
                        Container(
                          padding: EdgeInsets.all(8),
                          color: Colors.blue.shade900,
                          child: Column(
                            children: [
                              Text(
                                "Total No. of Questions - ${widget.paper.questions?.length ?? 0}",
                                style: TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold),
                              ),
                              SizedBox(height: 10),
                              Wrap(
                                spacing: 8,
                                runSpacing: 6,
                                children: [
                                  _buildStatusBox("Attempted", Colors.green),
                                  _buildStatusBox(
                                      "Answer Later", Colors.orange),
                                  _buildStatusBox("Not Visited", Colors.white),
                                  _buildStatusBox("Not Answered", Colors.red),
                                ],
                              ),
                            ],
                          ),
                        ),
                        Expanded(
                          child: GridView.builder(
                            padding: EdgeInsets.all(12),
                            gridDelegate:
                                SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 5,
                              crossAxisSpacing: 10,
                              mainAxisSpacing: 10,
                              childAspectRatio: 1.2,
                            ),
                            itemCount: widget.paper.questions!.length,
                            itemBuilder: (context, index) {
                              final qId = widget.paper.questions![index].id!;

                              Color boxColor;

                              if (selectedAnswers.containsKey(qId)) {
                                if (markedForLater.contains(qId)) {
                                  boxColor = answerLaterColor;
                                } else {
                                  boxColor = attemptedColor;
                                }
                              }


                              // else if (currentIndex > index) {
                              //   boxColor = notAnsweredColor;
                              // }
                              // Check if visited

                              else if (visitedQuestions.contains(index)) {
                                if (!selectedAnswers.containsKey(qId)) {
                                  boxColor = notAnsweredColor;
                                }else{
                                boxColor = notVisitedColor;
                              }
                              }

                              else {
                                boxColor = notVisitedColor;
                              }

                              return GestureDetector(
                                onTap: () {
                                  setState(() {
                                    currentIndex = index;
                                    showOverview = false;
                                    onQuestionOpen(currentIndex);
                                  });
                                },
                                child: Container(
                                    alignment: Alignment.center,
                                    decoration: BoxDecoration(
                                      color: boxColor,
                                      border: Border.all(color: Colors.black),
                                      borderRadius: BorderRadius.circular(6),
                                    ),
                                    child: Text("${index + 1}",
                                        style: TextStyle(
                                          fontWeight: FontWeight.bold,
                                          color: boxColor == notVisitedColor
                                              ? Colors.black
                                              : Colors.white,
                                        ))),
                              );
                            },
                          ),
                        ),
                        ElevatedButton(
                          onPressed: () {
                            showSubmitSummaryDialog(context);
                            // showSubmitDialog(context);
                          },
                          child: Text("Submit Exam",style: TextStyle(color: Colors.white),),
                          style: ElevatedButton.styleFrom(

                              backgroundColor: Colors.blue.shade900),
                        ),
                        SizedBox(height: 16),
                      ],
                    ),
                  ),
                ),
              )
          ],
        ),
        bottomNavigationBar: Container(
          color: primaryColor,
          child: Row(
            children: [
              Expanded(
                  flex: 2,
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Container(
                      decoration: BoxDecoration(
                        border: Border.all(color: currentIndex > 0 ?Colors.white:Colors.grey, width: 2), // White border
                        borderRadius: BorderRadius.circular(10), // Rounded corners
                        color: Colors.transparent, // No fill color
                      ),
                      padding: const EdgeInsets.all(0), // Space inside the border
                      child: IconButton(
                        onPressed: currentIndex > 0
                            ? () {
                          setState(() {
                            onQuestionOpen(currentIndex);
                            currentIndex--;
                          });
                        }
                            : null,
                        icon: Icon(Icons.arrow_back_ios, color: currentIndex > 0 ?Colors.white:Colors.grey),
                      ),
                    ),
                  )

              ),
              Expanded(
                flex: 4,
                child: ElevatedButton(
                  onPressed: currentIndex <
                      widget.paper.questions!.length - 1
                      ? () {
                    onQuestionOpen(currentIndex);
                    setState(() {
                      markedForLater.add(widget
                          .paper.questions![currentIndex].id!);
                      currentIndex++;
                    });
                  }
                      : () {
                    showSubmitSummaryDialog(context);
                    // showSubmitDialog(context);
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    padding: EdgeInsets.zero, // Removes internal padding
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  child: Text(
                    'Answer Later',
                    style: TextStyle(color: primaryColor,fontSize: 12),
                  ),
                ),
              ),
              Expanded(
                flex: 4,
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: ElevatedButton(
                    onPressed: () {
                      // Clear selected answer
                      setState(() {
                        onQuestionOpen(currentIndex);
                        selectedAnswers.remove(
                            widget.paper.questions![currentIndex].id!);
                        markedForLater.remove(
                            widget.paper.questions![currentIndex].id!);
                      });
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      padding: EdgeInsets.zero, // Removes internal padding

                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    child: Text(
                      ' Clear Response ',
                      style: TextStyle(color: primaryColor,fontSize: 12),
                    ),
                  ),
                ),
              ),
              Expanded(
                flex: 2,
                child:
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Container(
                    decoration: BoxDecoration(
                      border: Border.all(color: currentIndex < widget.paper.questions!.length - 1 ?Colors.white:Colors.grey, width: 2), // White border
                      borderRadius: BorderRadius.circular(10), // Rounded corners
                      color: Colors.transparent, // No fill color
                    ),
                    padding: const EdgeInsets.all(0), // Space inside the border
                    child: IconButton(
                      onPressed: currentIndex < widget.paper.questions!.length - 1
                          ? () {
                        onQuestionOpen(currentIndex);
                        setState(() {
                          currentIndex++;
                        });
                      }
                          : () {
                        onQuestionOpen(currentIndex);
                        showSubmitSummaryDialog(context);
                        // showSubmitDialog(context);
                      },
                      icon: Icon(Icons.arrow_forward_ios, color: currentIndex < widget.paper.questions!.length - 1 ?Colors.white:Colors.grey),
                    ),
                  ),
                )


              ),
            ],
          ),
        ),
      )

    );
  }

  Widget _buildStatusBox(String label, Color color) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.bold,
          color: color == Colors.white ? Colors.black : Colors.white,
        ),
      ),
    );
  }
}
