class AddStudentCourseModel {
  bool? status;
  String? enrollmentNo;
  String? message;

  AddStudentCourseModel({this.status, this.enrollmentNo, this.message});

  AddStudentCourseModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    enrollmentNo = json['enrollment_no'];
    message = json['message'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    data['enrollment_no'] = this.enrollmentNo;
    data['message'] = this.message;
    return data;
  }
}
