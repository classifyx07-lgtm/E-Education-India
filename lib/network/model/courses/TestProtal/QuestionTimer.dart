import 'dart:async';

import 'package:flutter/material.dart';
import 'package:rainboweduzone/network/model/courses/Models/myTestProtalModel.dart';
import 'package:rainboweduzone/network/model/courses/TestProtal/optionSelected.dart';


class QuestionTimer extends StatefulWidget {
  OptionSelected optionSelected;
  Questions question;

  QuestionTimer(this.optionSelected, this.question, {super.key});

  @override
  State<StatefulWidget> createState() {
    return _QuestionTimer();
  }
}

class _QuestionTimer extends State<QuestionTimer> {
  _QuestionTimer();
  String minutesShow = '';
  String secondsShow = '';
  late Timer timer;
  @override
  void didUpdateWidget(QuestionTimer oldWidget) {
    //startTimer(getQuestionTime(widget.question.id));
    timer.cancel();
    // startTimer(getQuestionTime(widget.question.id));
    super.didUpdateWidget(oldWidget);
  }

  @override
  void initState() {
    //   print('init state '+getQuestionTime(widget.question.id).toString());
    //startTimer(getQuestionTime(widget.question.id));
    startTimer(getQuestionTime(widget.question.id));
    // WidgetsBinding.instance
    //     .addObserver(LifecycleEventHandler(inactiveCallBack: () async {
    //   print("inactiveCallBack");
    //   final timer = PausableTimer(Duration(seconds: 1), () => print('Fired!'));
    //   timer?.cancel();
    //   }, pausedCallBack: () async {
    //   // final timer =await  PausableTimer(Duration(seconds: 1), () => print('Fired!'));
    //   // timer?.pause();
    //   setState(() {
    //     timer.cancel();
    //   });
    //   print("pausedCallBack 123");
    // }, detachedCallBack: () async {
    //   setState(() {
    //     timer.cancel();
    //   });
    //
    //
    //   print("detachedCallBack");
    // }, resumeCallBack: () async {
    //   final timer = PausableTimer(Duration(seconds: 1), () => print('Fired!'));
    //   timer?.start();
    //
    //   print("resumeCallBack");
    // }));

    super.initState();
  }

  int getQuestionTime(questionId) {
    var questionTiming =
    widget.optionSelected.getQuestionTime(widget.question.id ?? "0");
    if (questionTiming != null) {
      return questionTiming;
    } else {
      return 0;
    }
  }

  startTimer(newTime) {
    timer = Timer.periodic(const Duration(seconds: 1), (Timer t) {
      // print('timer every second ' + newTime.toString());
      int minutes = newTime ~/ 60;
      int seconds = newTime % 60;
      if (mounted) {
        setState(() {
          newTime = newTime + 1;
          minutes = newTime ~/ 60;
          seconds = newTime % 60;
          minutesShow = minutes.toString();
          secondsShow = seconds.toString();
          widget.optionSelected
              .setQuestionTime(newTime, widget.question.id! ?? "0");
        });
      }
    });
  }

  @override
  void dispose() {
    timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: <Widget>[
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Text(
            minutesShow,
            style: const TextStyle(fontSize: 20, color: Colors.black),
          ),
        ),
        const Text(
          ':',
          style: TextStyle(
              fontSize: 20, fontWeight: FontWeight.bold, color: Colors.black),
        ),
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Text(
            secondsShow,
            style: const TextStyle(fontSize: 18, color: Colors.black),
          ),
        ),
      ],
    );
  }
}
