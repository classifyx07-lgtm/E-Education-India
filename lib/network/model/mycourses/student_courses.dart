class StudentCourses {
  bool? status;

  List<StudentCoursesList>? data;
  int? count;

  StudentCourses({this.status, this.data, this.count});

  StudentCourses.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    if (json['data'] != null) {
      data = <StudentCoursesList>[];
      json['data'].forEach((v) {
        data!.add(new StudentCoursesList.fromJson(v));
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

class StudentCoursesList {
  String? courseId;
  String? courseName;
  String? courseAmount;
  String? courseDuration;
  String? courseImage;
  String? courseDescription;
  String? enrollmentNo;
  String? courseStartTime;
  String? purchaseStatus;
  String? totalDays;
  String? courseEndTime;
  String? mrp;
  String? referral_code;
  String? referralAmount;
  String? cashback_amount;

  StudentCoursesList({
    this.courseId,
    this.courseName,
    this.courseAmount,
    this.courseDuration,
    this.courseImage,
    this.courseDescription,
    this.enrollmentNo,
    this.courseStartTime,
    this.purchaseStatus,
    this.totalDays,
    this.courseEndTime,
    this.mrp,
    this.referral_code,
    this.referralAmount,
    this.cashback_amount,
  });

  StudentCoursesList.fromJson(Map<String, dynamic> json) {
    courseId = json['course_id'];
    courseName = json['course_name'];
    courseAmount = json['course_amount'];
    courseDuration = json['course_duration'];
    courseImage = json['course_image'];
    courseDescription = json['course_description'];
    enrollmentNo = json['enrollment_no'];
    courseStartTime = json['course_start_time'];
    purchaseStatus = json['purchase_status'];
    totalDays = json['total_days'];
    courseEndTime = json['course_end_time'];
    mrp = json['mrp'];
    referral_code = json['referral_code'];
    referralAmount = json['referral_amount'];
    cashback_amount = json['cashback_amount'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['course_id'] = this.courseId;
    data['course_name'] = this.courseName;
    data['course_amount'] = this.courseAmount;
    data['course_duration'] = this.courseDuration;
    data['course_image'] = this.courseImage;
    data['course_description'] = this.courseDescription;
    data['enrollment_no'] = this.enrollmentNo;
    data['course_start_time'] = this.courseStartTime;
    data['purchase_status'] = this.purchaseStatus;
    data['total_days'] = this.totalDays;
    data['course_end_time'] = this.courseEndTime;
    data['referral_code'] = this.referral_code;
    data['mrp'] = this.mrp;
    data['referral_amount'] = this.referralAmount;
    data['cashback_amount'] = this.cashback_amount;

    return data;
  }
}
