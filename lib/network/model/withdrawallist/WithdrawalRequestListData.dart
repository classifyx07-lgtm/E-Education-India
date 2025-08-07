class WithdrawalRequestListData {
  bool? status;
  int? count;
  List<WithdrawalRequestList>? data;

  WithdrawalRequestListData({this.status, this.count, this.data});

  WithdrawalRequestListData.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    count = json['count'];
    if (json['data'] != null) {
      data = <WithdrawalRequestList>[];
      json['data'].forEach((v) {
        data!.add(new WithdrawalRequestList.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    data['count'] = this.count;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class WithdrawalRequestList {
  String? date;
  String? orderId;
  String? amount;
  String? updateTime;
  String? status;
  String? paymentId;
  String? reason;

  WithdrawalRequestList(
      {this.date,
        this.orderId,
        this.amount,
        this.updateTime,
        this.status,
        this.paymentId,
        this.reason});

  WithdrawalRequestList.fromJson(Map<String, dynamic> json) {
    date = json['date'];
    orderId = json['order_id'];
    amount = json['amount'];
    updateTime = json['update_time'];
    status = json['status'];
    paymentId = json['payment_id'];
    reason = json['reason'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['date'] = this.date;
    data['order_id'] = this.orderId;
    data['amount'] = this.amount;
    data['update_time'] = this.updateTime;
    data['status'] = this.status;
    data['payment_id'] = this.paymentId;
    data['reason'] = this.reason;
    return data;
  }
}
