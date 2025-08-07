import 'package:flutter/material.dart';
import 'package:rainboweduzone/network/model/courses/Models/myTestProtalModel.dart';
import 'package:rainboweduzone/network/model/courses/TestProtal/optionSelected.dart';

class TestScreen extends StatefulWidget {
  Questions question;
  OptionSelected optionSelected;

  TestScreen(this.question, this.optionSelected,
      {super.key});

  @override
  State<StatefulWidget> createState() {
    return _TestScreen(question, optionSelected);
  }
}

class _TestScreen extends State<TestScreen> {
  Questions question;
  OptionSelected optionSelected;
  _TestScreen(this.question, this.optionSelected);
  String dynamicData = '';
  var webViewHeight;

  @override
  initState() {
    //dynamicData = widget.question.dynamicText;
    //widget.question.dynamicText = null;
    super.initState();
  }



  isDirection(var direction) {
    if (direction['id'] == null) {
      return false;
    } else {
      return true;
    }
  }

  hasDirectionPicture(var direction) {
    if (direction['picture'] != null && direction['picture'].length > 4) {
      return true;
    } else {
      return false;
    }
  }

  hasDirectionText(var direction) {
    if (direction['text'] != null && direction['text'].length > 1) {
      return true;
    } else {
      return false;
    }
  }

  hasQuestionImage(var question) {
    if (question.picture != null) {
      return true;
    } else {
      return false;
    }
  }

  getQuestionImage(String url) {
    if (url != null) {
      return url;
    } else {
      return 'https://picsum.photos/id/237/200/300';
    }
  }

  hasQuestionText(var question) {
    if (question.text == null) {
      return false;
    } else {
      return true;
    }
  }

  isDynamicText(question) {
    if (question.dynamicText == null) {
      return false;
    } else {
      return true;
    }
  }



  getHeight(he) {
    //print('getheight ' + he.runtimeType);
    if (he != null) {
      // print(he.toString());
      // print(he.runtimeType);
    } else {
      // print('he is nulll');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Column(children: <Widget>[
          //QuestionTimer(widget.optionSelected, widget.question),


               Padding(
                 padding: const EdgeInsets.all(12.0),
                 child: Text(widget.question!.question ?? ""),
               )



          //Divider(height: 5.0, color: Colors.black),
        ]),
      ),
    );
  }
}
