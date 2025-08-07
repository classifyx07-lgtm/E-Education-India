class CreateOrderModel {
  bool? status;
  String? message;
  String? orderId;
  OrdersData? ordersData;
  Keys? keys;

  CreateOrderModel(
      {this.status, this.message, this.orderId, this.ordersData, this.keys});

  CreateOrderModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    orderId = json['order_id'];
    ordersData = json['orders_data'] != null
        ? new OrdersData.fromJson(json['orders_data'])
        : null;
    keys = json['keys'] != null ? new Keys.fromJson(json['keys']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    data['message'] = this.message;
    data['order_id'] = this.orderId;
    if (this.ordersData != null) {
      data['orders_data'] = this.ordersData!.toJson();
    }
    if (this.keys != null) {
      data['keys'] = this.keys!.toJson();
    }
    return data;
  }
}

class OrdersData {
  int? amount;
  String? receipt;
  String? currency;
  Notes? notes;

  OrdersData({this.amount, this.receipt, this.currency, this.notes});

  OrdersData.fromJson(Map<String, dynamic> json) {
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

class Keys {
  String? key;
  String? secret;

  Keys({this.key, this.secret});

  Keys.fromJson(Map<String, dynamic> json) {
    key = json['key'];
    secret = json['secret'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['key'] = this.key;
    data['secret'] = this.secret;
    return data;
  }
}


