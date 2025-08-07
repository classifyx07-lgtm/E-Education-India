class UpdatePassword {
  bool? status;
  String? token;
  List<Details>? details;
  String? message;

  UpdatePassword({this.status, this.token, this.details, this.message});

  UpdatePassword.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    token = json['token'];
    if (json['details'] != null) {
      details = <Details>[];
      json['details'].forEach((v) {
        details!.add(new Details.fromJson(v));
      });
    }
    message = json['message'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    data['token'] = this.token;
    if (this.details != null) {
      data['details'] = this.details!.map((v) => v.toJson()).toList();
    }
    data['message'] = this.message;
    return data;
  }
}

class Details {
  String? name;
  String? email;
  String? mobile;

  Details({this.name, this.email, this.mobile});

  Details.fromJson(Map<String, dynamic> json) {
    name = json['name'];
    email = json['email'];
    mobile = json['mobile'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['name'] = this.name;
    data['email'] = this.email;
    data['mobile'] = this.mobile;
    return data;
  }
}
