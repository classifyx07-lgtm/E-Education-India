import '../nonpurchasecourse/non_purchase_courses.dart';

class CoursesModel {
  bool? status;
  List<CoursesList>? data;
  int? count;
  String? message;

  CoursesModel({this.status, this.data, this.count, this.message});

  CoursesModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    if (json['data'] != null) {
      data = <CoursesList>[];
      json['data'].forEach((v) {
        data!.add(new CoursesList.fromJson(v));
      });
    }
    count = json['count'];
    message = json['message'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    data['count'] = this.count;
    data['message'] = this.message;
    return data;
  }
}

class CoursesList {
  String? id;
  String? courseName;
  String? amount;
  String? duration;
  String? referralAmount;
  String? image;
  String? course_image;
  String? mrp;
  String? referral_code;
  String? description;
  String? totalDays;
  String? cashback_amount;
  int? is_subscribe;
  List<DemoVideos>? demoVideos;

  CoursesList(
      {this.id,
      this.courseName,
      this.amount,
      this.duration,
      this.referralAmount,
      this.image,
      this.course_image,
      this.mrp,
      this.description,
      this.totalDays,
      this.referral_code,
      this.is_subscribe,
      this.cashback_amount,
      this.demoVideos});

  CoursesList.fromJson(Map<String, dynamic> json) {
    id = json['course_id'];
    courseName = json['course_name'];
    amount = json['amount'];
    duration = json['duration'];
    referralAmount = json['referral_amount'];
    image = json['image'];
    course_image = json['course_image'];
    mrp = json['mrp'];
    description = json['description'];
    totalDays = json['total_days'];
    referral_code = json['referral_code'];
    is_subscribe = json['is_subscribe'];
    cashback_amount = json['cashback_amount'];
    if (json['demo_videos'] != null) {
      demoVideos = <DemoVideos>[];
      json['demo_videos'].forEach((v) {
        demoVideos!.add(new DemoVideos.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['course_name'] = this.courseName;
    data['amount'] = this.amount;
    data['duration'] = this.duration;
    data['referral_amount'] = this.referralAmount;
    data['image'] = this.image;
    data['course_image'] = this.course_image;
    data['mrp'] = this.mrp;
    data['description'] = this.description;
    data['total_days'] = this.totalDays;
    data['referral_code'] = this.referral_code;
    data['is_subscribe'] = this.is_subscribe;
    data['cashback_amount'] = this.cashback_amount;
    if (this.demoVideos != null) {
      data['demo_videos'] = this.demoVideos!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

/*class DemoVideos {
  String? materialId;
  String? isDemo;
  String? title;
  String? description;
  String? youtubeUrl;
  String? videoId;

  DemoVideos(
      {this.materialId,
      this.isDemo,
      this.title,
      this.description,
      this.youtubeUrl,
      this.videoId});

  DemoVideos.fromJson(Map<String, dynamic> json) {
    materialId = json['material_id'];
    isDemo = json['isDemo'];
    title = json['title'];
    description = json['description'];
    youtubeUrl = json['youtube_url'];
    videoId = json['videoId'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['material_id'] = this.materialId;
    data['isDemo'] = this.isDemo;
    data['title'] = this.title;
    data['description'] = this.description;
    data['youtube_url'] = this.youtubeUrl;
    data['videoId'] = this.videoId;
    return data;
  }
}*/
