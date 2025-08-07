class NonPurchaseCoursesModel {
  bool? status;
  List<NonPurchaseCoursesList>? data;
  int? count;

  NonPurchaseCoursesModel({this.status, this.data, this.count});

  NonPurchaseCoursesModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    if (json['data'] != null) {
      data = <NonPurchaseCoursesList>[];
      json['data'].forEach((v) {
        data!.add(new NonPurchaseCoursesList.fromJson(v));
      });
    }
    count = json['count'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    data['count'] = this.count;
    return data;
  }
}

class NonPurchaseCoursesList {
  String? courseId;
  String? courseName;
  String? courseAmount;
  String? courseDuration;
  String? courseImage;
  String? mrp;
  String? courseDescription;
  String? totalDays;
  String? referral_code;
  String? referralAmount;
  String? cashback_amount;
  List<DemoVideos>? demoVideos;

  NonPurchaseCoursesList(
      {this.courseId,
        this.courseName,
        this.courseAmount,
        this.courseDuration,
        this.courseImage,
        this.mrp,
        this.courseDescription,
        this.totalDays,
        this.referral_code,
        this.referralAmount,
        this.cashback_amount,
        this.demoVideos});

  NonPurchaseCoursesList.fromJson(Map<String, dynamic> json) {
    courseId = json['course_id'];
    courseName = json['course_name'];
    courseAmount = json['course_amount'];
    courseDuration = json['course_duration'];
    courseImage = json['course_image'];
    mrp = json['mrp'];
    courseDescription = json['course_description'];
    totalDays = json['total_days'];
    referral_code = json['referral_code'];
    referralAmount = json['referral_amount'];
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
    data['course_id'] = this.courseId;
    data['course_name'] = this.courseName;
    data['course_amount'] = this.courseAmount;
    data['course_duration'] = this.courseDuration;
    data['course_image'] = this.courseImage;
    data['mrp'] = this.mrp;
    data['course_description'] = this.courseDescription;
    data['total_days'] = this.totalDays;
    data['referral_code'] = this.referral_code;
    data['referral_amount'] = this.referralAmount;
    data['cashback_amount'] = this.cashback_amount;
    if (this.demoVideos != null) {
      data['demo_videos'] = this.demoVideos!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class DemoVideos {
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
}
