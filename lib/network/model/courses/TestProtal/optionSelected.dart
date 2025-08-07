import 'package:flutter/material.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:rainboweduzone/common/app_colors.dart';
import 'package:rainboweduzone/network/model/courses/Models/myTestProtalModel.dart';

class OptionSelected with ChangeNotifier {
  List<List> _options = [];
  List<List> _questionTimer = [];
  int totalTime = 0;
  InAppWebViewController? webViewController;

  setWebViewController(controller) {
    webViewController = controller;
    print(webViewController);
    print(' option selected web view assigned');
  }

  resumeWebView() {
    print('resuming webview');
    if (webViewController != null) {
      webViewController?.resumeTimers();
      print('webview resumed');
    } else {
      print('web view is nulll');
    }
  }

  pauseWebView() {
    if (webViewController != null) {
      webViewController?.pauseTimers();
    }
  }

  setTotalTime(int time) {
    totalTime = time;
  }

  int getTotalTime() {
    return totalTime;
  }

  void setOptions(int questionId, int optionId) {
    if (_options.length != 0) {
      bool found = false;
      bool rewrite = false;
      int? whereIndex;

      for (var o in _options) {
        if (o[0] == questionId && o[1] == optionId) {
          found = true;
        } else if (o[0] == questionId && o[1] != optionId) {
          rewrite = true;
          whereIndex = _options.indexOf(o);
        }
      }
      if (found == true) {
        print('duplicate entry');
      } else if (rewrite == true) {
        _options.removeAt(whereIndex ?? 0);
        List opt = [questionId, optionId];
        _options.add(opt);
      } else if (found == false && rewrite == false) {
        List opt = [questionId, optionId];
        _options.add(opt);
      }
    } else {
      print('adding first item in options');
      List opt = [questionId, optionId];
      _options.add(opt);
      notifyListeners();
    }
  }

  resetOption(String questionId) {
    if (_options != null) {
      var value;
      for (var o in _options) {
        if (o[0] == questionId) {
          value = o;
        }
      }
      if (value != null) {
        _options.removeWhere((e) => e == value);
        Fluttertoast.showToast(msg: "value reset successfully.");
      } else {
        Fluttertoast.showToast(msg: "value already reset.");
      }
    } else {
      Fluttertoast.showToast(msg: "restart test");
      return 0;
    }
    notifyListeners();
  }

  getOption(int questionId) {
    if (_options != null) {
      for (var o in _options) {
        if (o[0] == questionId) {
          int ind = _options.indexOf(o);
          return _options[ind][1];
        } else {}
      }
    } else {
      print('options in null');
      return 0;
    }
  }

  List getAttempted() {
    List questionIds = [];
    if (_options.length != 0) {
      for (var o in _options) {
        questionIds.add(o[0]);
      }
      return questionIds;
    } else {
      return questionIds;
    }
  }

  setQuestionTime(String questionTime, String questionId) {
    if (_questionTimer.length != 0) {
      bool found = false;
      bool rewrite = false;
      int? whereIndex;

      for (var o in _questionTimer) {
        if (o[0] == questionId && o[1] == questionTime) {
          found = true;
        } else if (o[0] == questionId && o[1] != questionTime) {
          rewrite = true;
          whereIndex = _questionTimer.indexOf(o);
        }
      }
      if (found == true) {
      } else if (rewrite == true) {
        _questionTimer.removeAt(whereIndex ?? 0);
        List timerIds = [questionId, questionTime];
        _questionTimer.add(timerIds);
      } else if (found == false && rewrite == false) {
        List timerIds = [questionId, questionTime];
        _questionTimer.add(timerIds);
      }
    } else {
      List timerIds = [questionId, questionTime];
      _questionTimer.add(timerIds);
      notifyListeners();
    }
  }

  getQuestionTime(String questionId) {
    if (_questionTimer != null) {
      for (var o in _questionTimer) {
        if (o[0] == questionId) {
          int ind = _questionTimer.indexOf(o);
          return _questionTimer[ind][1];
        }
      }
    } else {
      return 0;
    }
  }

  List getSubmitAnswers(List allQuestionIds) {
    if (_options.length != 0 && _questionTimer.length != 0) {
      print('options ${_options.toString()}');
      for (int qid in allQuestionIds) {
        bool found = false;
        for (var o in _options) {
          if (qid == o[0]) {
            found = true;
            if (o.length == 2) {
              int time = getQuestionTime(qid as String);
              o.add(time);
            }
            break;
          }
        }
        if (found == false) {
          List opt = [qid, -1, 0];
          _options.add(opt);
        }
      }
      for (var opt in _options) {
        if (opt[2] == null) {
          opt[2] = 1;
        }
      }
      return _options;
    } else if (_options.length == 0) {
      for (int qid in allQuestionIds) {
        List opt = [qid, -1, 0];
        _options.add(opt);
      }
      return _options;
    }
    return [];
  }
}


class OptionsWidget extends StatefulWidget {
  List<Options> options;
  OptionSelected optionSelected;
  Questions question;
  OptionsWidget(this.options, this.optionSelected, this.question, {super.key});

  @override
  State<StatefulWidget> createState() {
    return _OptionsWidget(options, optionSelected, question);
  }
}

class _OptionsWidget extends State<OptionsWidget> {
  List<Options> options;
  OptionSelected optionSelected;
  Questions question;
  _OptionsWidget(this.options, this.optionSelected, this.question);
  int? groupValue;

  @override
  Widget build(BuildContext context) {
    groupValue = widget.optionSelected.getOption(int.parse(widget.question.id!) ?? 0);

    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Expanded(
              child: SizedBox(
                height: 180,
                child: ListView.builder(
                  //scrollDirection: Axis.horizontal,
                    shrinkWrap: true,
                    itemCount: widget.question.options?.length ?? 0,
                    itemBuilder: (BuildContext context, int index) {
                      return Padding(
                        padding: const EdgeInsets.only(top: 13),
                        child: GestureDetector(

                          child: Row(
                            //mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              SizedBox(
                                height: 15,
                                child: Radio<int?>(
                                  value: int.parse(widget.options[index].id!),
                                  groupValue: groupValue,
                                  onChanged: (int? e) => onSelected(e ?? 0),
                                  activeColor: primaryColor,
                                ),
                              ),
                              Container(
                                width: MediaQuery.of(context).size.width-50,
                                child: Text(widget.question.options?[index].optionText! ?? "",
                                maxLines: 2,
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    }),
              ),
            ),

          ],
        ),
        // Padding(
        //   padding: const EdgeInsets.only(right: 8.0),
        //   child: ElevatedButton(
        //     onPressed: () async {
        //       optionSelected.resetOption(widget.question.id! ?? "0");
        //       setState(() {});
        //     },
        //     style: ElevatedButton.styleFrom(
        //       backgroundColor: primaryColor,
        //       shadowColor: Colors.black12,
        //     ),
        //     child: const Text("Reset"),
        //   ),
        // ),
      ],
    );

    /*return ListView.builder(
        itemCount: options.length,
        itemBuilder: (context,int index){
          return Row(
            children: <Widget>[
              Radio(
                value: widget.options[index].id,
                groupValue: groupValue,
                onChanged: (int e)=> onSelected(e),
                activeColor: primaryColor,
              ),
              Text(options[index].text,style: TextStyle(fontSize: 15),)
            ],
          );
        },shrinkWrap: true,
      );*/

    /*return  ListView.builder(
      shrinkWrap: true,
        itemCount: widget.question.options.length,
        itemBuilder: (BuildContext context, int index) {
          return Row(
            children: [
              Text(widget.question.options[index].text),
            ],
          );
        });*/
  }

  onSelected(int e) {
    setState(() {
      groupValue = e;
      widget.optionSelected.setOptions(int.parse(widget.question.id!) ?? 0, e);
    });
  }

  getSelected(questionId) {
    setState(() {
      widget.optionSelected.getOption(int.parse(widget.question.id!) ?? 0);
    });
  }
}
