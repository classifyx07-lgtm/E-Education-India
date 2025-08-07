class MyExamModel {
  bool? status;
  List<PaperData>? data;

  MyExamModel({this.status, this.data});

  MyExamModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    if (json['data'] != null) {
      data = <PaperData>[];
      json['data'].forEach((v) {
        data!.add(new PaperData.fromJson(v));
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

class PaperData {
  String? paperId;
  String? courseId;
  String? duration;
  String? durationType;
  String? title;
  String? totalQuestion;
  String? schedule;
  String? timer;
  int? isSubmitted;
  SubmittedDetails? submittedDetails;


  PaperData(
      {this.paperId,
        this.courseId,
        this.duration,
        this.durationType,
        this.title,
        this.totalQuestion,
        this.schedule,
        this.timer,
        this.isSubmitted,
        this.submittedDetails
      });

  PaperData.fromJson(Map<String, dynamic> json) {
    paperId = json['paper_id'];
    courseId = json['course_id'];
    duration = json['duration'];
    durationType = json['duration_type'];
    title = json['title'];
    totalQuestion = json['total_question'];
    schedule = json['schedule'];
    timer = json['timer'];
    isSubmitted = json['isSubmitted'];
    submittedDetails = json['submittedDetails'] != null
        ? new SubmittedDetails.fromJson(json['submittedDetails'])
        : null;  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['paper_id'] = this.paperId;
    data['course_id'] = this.courseId;
    data['duration'] = this.duration;
    data['duration_type'] = this.durationType;
    data['title'] = this.title;
    data['total_question'] = this.totalQuestion;
    data['schedule'] = this.schedule;
    return data;
  }
}
class SubmittedDetails {
  String? dateTime;

  SubmittedDetails({this.dateTime});

  SubmittedDetails.fromJson(Map<String, dynamic> json) {
    dateTime = json['dateTime'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['dateTime'] = this.dateTime;
    return data;
  }
}