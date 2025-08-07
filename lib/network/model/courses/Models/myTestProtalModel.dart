class MyTestModel {
  bool? status;
  List<QuestionData>? data;

  MyTestModel({this.status, this.data});

  MyTestModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    if (json['data'] != null) {
      data = <QuestionData>[];
      json['data'].forEach((v) {
        data!.add(new QuestionData.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class QuestionData {
  String? paperId;
  String? courseId;
  String? duration;
  String? durationType;
  String? title;
  String? totalQuestion;
  String? schedule;
  String? timer;

  List<Questions>? questions;

  QuestionData(
      {this.paperId,
        this.courseId,
        this.duration,
        this.durationType,
        this.title,
        this.totalQuestion,
        this.schedule,
        this.timer,
        this.questions});

  QuestionData.fromJson(Map<String, dynamic> json) {
    paperId = json['paper_id'];
    courseId = json['course_id'];
    duration = json['duration'];
    durationType = json['duration_type'];
    title = json['title'];
    totalQuestion = json['total_question'];
    schedule = json['schedule'];
    timer = json['timer'];

    if (json['questions'] != null) {
      questions = <Questions>[];
      json['questions'].forEach((v) {
        questions!.add(new Questions.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['paper_id'] = this.paperId;
    data['course_id'] = this.courseId;
    data['duration'] = this.duration;
    data['duration_type'] = this.durationType;
    data['title'] = this.title;
    data['total_question'] = this.totalQuestion;
    data['schedule'] = this.schedule;

    if (this.questions != null) {
      data['questions'] = this.questions!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Questions {
  String? id;
  String? topicId;
  String? question;
  String? createdAt;
  List<Options>? options;

  Questions(
      {this.id, this.topicId, this.question, this.createdAt, this.options});

  Questions.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    topicId = json['topic_id'];
    question = json['question'];
    createdAt = json['created_at'];
    if (json['options'] != null) {
      options = <Options>[];
      json['options'].forEach((v) {
        options!.add(new Options.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['topic_id'] = this.topicId;
    data['question'] = this.question;
    data['created_at'] = this.createdAt;
    if (this.options != null) {
      data['options'] = this.options!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Options {
  String? id;
  String? optionText;
  String? questionId;

  Options({this.id, this.optionText, this.questionId});

  Options.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    optionText = json['option_text'];
    questionId = json['question_id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['option_text'] = this.optionText;
    data['question_id'] = this.questionId;
    return data;
  }
}
