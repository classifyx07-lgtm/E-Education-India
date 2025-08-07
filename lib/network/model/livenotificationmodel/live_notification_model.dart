class LiveNotificationModel {
  bool? status;
  String? message;
  List<LiveNotificationList>? data;
  int? count;

  LiveNotificationModel({this.status, this.message, this.data, this.count});

  LiveNotificationModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    if (json['data'] != null) {
      data = <LiveNotificationList>[];
      json['data'].forEach((v) {
        data!.add(new LiveNotificationList.fromJson(v));
      });
    }
    count = json['count'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    data['message'] = this.message;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    data['count'] = this.count;
    return data;
  }
}

class LiveNotificationList {
  String? title;
  String? description;
  String? url;
  String? starttime;
  String? endtime;

  LiveNotificationList({this.title, this.description, this.url, this.starttime, this.endtime});

  LiveNotificationList.fromJson(Map<String, dynamic> json) {
    title = json['title'];
    description = json['description'];
    url = json['url'];
    starttime = json['starttime'];
    endtime = json['endtime'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['title'] = this.title;
    data['description'] = this.description;
    data['url'] = this.url;
    data['starttime'] = this.starttime;
    data['endtime'] = this.endtime;
    return data;
  }
}
