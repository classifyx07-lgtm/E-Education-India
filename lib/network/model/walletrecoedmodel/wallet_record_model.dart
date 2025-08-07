class WalletRecordsModel {
  bool? status;
  List<WalletRecordList>? data;
  int? count;

  WalletRecordsModel({this.status, this.data, this.count});

  WalletRecordsModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    if (json['data'] != null) {
      data = <WalletRecordList>[];
      json['data'].forEach((v) {
        data!.add(new WalletRecordList.fromJson(v));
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

class WalletRecordList {
  String? courseStartTime;
  String? type;
  String? purchaseAmount;
  String? enrollmentNo;
  String? referralId;
  String? courseId;
  String? name;
  String? contactNumber;

  WalletRecordList(
      {this.courseStartTime,
        this.type,
        this.purchaseAmount,
        this.enrollmentNo,
        this.referralId,
        this.courseId,
        this.name,
        this.contactNumber});

  WalletRecordList.fromJson(Map<String, dynamic> json) {
    courseStartTime = json['course_start_time'];
    type = json['type'];
    purchaseAmount = json['purchase_amount'];
    enrollmentNo = json['enrollment_no'];
    referralId = json['referral_id'];
    courseId = json['course_id'];
    name = json['name'];
    contactNumber = json['contact_number'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['course_start_time'] = this.courseStartTime;
    data['type'] = this.type;
    data['purchase_amount'] = this.purchaseAmount;
    data['enrollment_no'] = this.enrollmentNo;
    data['referral_id'] = this.referralId;
    data['course_id'] = this.courseId;
    data['name'] = this.name;
    data['contact_number'] = this.contactNumber;
    return data;
  }
}
