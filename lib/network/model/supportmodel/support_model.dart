class SupportModel {
  bool? status;
  List<SupportList>? data;
  int? count;

  SupportModel({this.status, this.data, this.count});

  SupportModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    if (json['data'] != null) {
      data = <SupportList>[];
      json['data'].forEach((v) {
        data!.add(new SupportList.fromJson(v));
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

class SupportList {
  String? title;
  String? value;
  String? type;
  String? url;

  SupportList({this.title, this.value, this.type, this.url});

  SupportList.fromJson(Map<String, dynamic> json) {
    title = json['title'];
    value = json['value'];
    type = json['type'];
    url = json['url'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['title'] = this.title;
    data['value'] = this.value;
    data['type'] = this.type;
    data['url'] = this.url;
    return data;
  }
}
