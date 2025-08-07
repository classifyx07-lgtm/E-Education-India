class VerifyReferralCodeModel {
  bool? status;
  String? courseId;
  String? referralId;
  String? cashbackAmount;

  VerifyReferralCodeModel(
      {this.status, this.courseId, this.referralId, this.cashbackAmount});

  VerifyReferralCodeModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    courseId = json['course_id'];
    referralId = json['referral id'];
    cashbackAmount = json['cashback_amount'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    data['course_id'] = this.courseId;
    data['referral id'] = this.referralId;
    data['cashback_amount'] = this.cashbackAmount;
    return data;
  }
}
