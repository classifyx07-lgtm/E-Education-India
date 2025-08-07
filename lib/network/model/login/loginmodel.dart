class LoginModel {
  bool? status;
  String? token;
  Details? details;
  String? message;

  LoginModel({this.status, this.token, this.details, this.message});

  LoginModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    token = json['token'];
    details =
    json['details'] != null ? new Details.fromJson(json['details']) : null;
    message = json['message'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    data['token'] = this.token;
    if (this.details != null) {
      data['details'] = this.details!.toJson();
    }
    data['message'] = this.message;
    return data;
  }
}

class Details {
  String? name;
  String? email;
  String? addedBy;
  String? admissionType;
  String? mobile;

  Details(
      {this.name, this.email, this.addedBy, this.admissionType, this.mobile});

  Details.fromJson(Map<String, dynamic> json) {
    name = json['name'];
    email = json['email'];
    addedBy = json['added_by'];
    admissionType = json['admission_type'];
    mobile = json['mobile'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['name'] = this.name;
    data['email'] = this.email;
    data['added_by'] = this.addedBy;
    data['admission_type'] = this.admissionType;
    data['mobile'] = this.mobile;
    return data;
  }
}
