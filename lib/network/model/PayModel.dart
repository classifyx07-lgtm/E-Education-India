class PayModelData {
  bool? status;
  String? message;
  String? orderId;
  OrderData? orderData;
  RazorpayD? razorpay;

  PayModelData(
      {this.status, this.message, this.orderId, this.orderData, this.razorpay});

  PayModelData.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    orderId = json['order_id'];
    orderData = json['order_data'] != null
        ? new OrderData.fromJson(json['order_data'])
        : null;
    razorpay = json['razorpay'] != null
        ? new RazorpayD.fromJson(json['razorpay'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    data['message'] = this.message;
    data['order_id'] = this.orderId;
    if (this.orderData != null) {
      data['order_data'] = this.orderData!.toJson();
    }
    if (this.razorpay != null) {
      data['razorpay'] = this.razorpay!.toJson();
    }
    return data;
  }
}

class OrderData {
  int? amount;
  String? receipt;
  String? currency;
  Notes? notes;

  OrderData({this.amount, this.receipt, this.currency, this.notes});

  OrderData.fromJson(Map<String, dynamic> json) {
    amount = json['amount'];
    receipt = json['receipt'];
    currency = json['currency'];
    notes = json['notes'] != null ? new Notes.fromJson(json['notes']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['amount'] = this.amount;
    data['receipt'] = this.receipt;
    data['currency'] = this.currency;
    if (this.notes != null) {
      data['notes'] = this.notes!.toJson();
    }
    return data;
  }
}

class Notes {
  String? studentId;
  String? courseId;

  Notes({this.studentId, this.courseId});

  Notes.fromJson(Map<String, dynamic> json) {
    studentId = json['student_id'];
    courseId = json['course_id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['student_id'] = this.studentId;
    data['course_id'] = this.courseId;
    return data;
  }
}

class RazorpayD {
  String? companyName;
  String? razorpayKey;
  String? razorpaySecretKey;
  String? comapnyDescription;

  RazorpayD(
      {this.companyName,
        this.razorpayKey,
        this.razorpaySecretKey,
        this.comapnyDescription});

  RazorpayD.fromJson(Map<String, dynamic> json) {
    companyName = json['company_name'];
    razorpayKey = json['razorpay_key'];
    razorpaySecretKey = json['razorpay_secret_key'];
    comapnyDescription = json['comapny_description'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['company_name'] = this.companyName;
    data['razorpay_key'] = this.razorpayKey;
    data['razorpay_secret_key'] = this.razorpaySecretKey;
    data['comapny_description'] = this.comapnyDescription;
    return data;
  }
}
