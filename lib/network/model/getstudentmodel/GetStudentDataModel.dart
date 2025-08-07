class GetStudentDataModel {
  bool? status;
  Student? student;
  Bank? bank;

  GetStudentDataModel({this.status, this.student, this.bank});

  GetStudentDataModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    student =
    json['student'] != null ? new Student.fromJson(json['student']) : null;
    bank = json['bank'] != null ? new Bank.fromJson(json['bank']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    if (this.student != null) {
      data['student'] = this.student!.toJson();
    }
    if (this.bank != null) {
      data['bank'] = this.bank!.toJson();
    }
    return data;
  }
}

class Student {
  String? studentId;
  String? name;
  String? profile;
  String? mobile;
  String? email;
  String? firebaseToken;
  String? wallet;

  Student(
      {this.studentId,
        this.name,
        this.profile,
        this.mobile,
        this.email,
        this.firebaseToken,
        this.wallet});

  Student.fromJson(Map<String, dynamic> json) {
    studentId = json['student_id'];
    name = json['name'];
    profile = json['profile'];
    mobile = json['mobile'];
    email = json['email'];
    firebaseToken = json['firebase_token'];
    wallet = json['wallet'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['student_id'] = this.studentId;
    data['name'] = this.name;
    data['profile'] = this.profile;
    data['mobile'] = this.mobile;
    data['email'] = this.email;
    data['firebase_token'] = this.firebaseToken;
    data['wallet'] = this.wallet;
    return data;
  }
}

class Bank {
  String? bankName;
  String? accountNumber;
  String? ifscCode;
  String? holderName;
  String? upi;

  Bank(
      {this.bankName,
        this.accountNumber,
        this.ifscCode,
        this.holderName,
        this.upi});

  Bank.fromJson(Map<String, dynamic> json) {
    bankName = json['bank_name'];
    accountNumber = json['account_number'];
    ifscCode = json['ifsc_code'];
    holderName = json['holder_name'];
    upi = json['upi'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['bank_name'] = this.bankName;
    data['account_number'] = this.accountNumber;
    data['ifsc_code'] = this.ifscCode;
    data['holder_name'] = this.holderName;
    data['upi'] = this.upi;
    return data;
  }
}
